import IEEE_754
import Testing

@Suite
struct `IEEE.754.Binary16+Conversion Tests` {
    typealias Binary16 = IEEE.`754`.Binary16

    static let finiteMagnitudes: Range<UInt16> = 0..<0x7C00

    @Test
    func `known patterns give their values`() {
        let known: [(UInt16, Double)] = [
            (0x0000, 0), (0x0001, 0x1p-24), (0x03FF, 0x1.FF8p-15), (0x0400, 0x1p-14),
            (0x3555, 0x1.554p-2), (0x3C00, 1), (0xC400, -4), (0x7BFF, 65504),
            (0x7C00, .infinity), (0xFC00, -.infinity),
        ]
        for (pattern, value) in known {
            #expect(Binary16.double(bitPattern: pattern) == value)
            #expect(Binary16.float(bitPattern: pattern) == Float(value))
            #expect(Binary16.bitPattern(rounding: value) == pattern)
            #expect(Binary16.bitPattern(rounding: Float(value)) == pattern)
        }
        #expect(Binary16.float(bitPattern: 0x8000).bitPattern == 0x8000_0000)
        #expect(Binary16.double(bitPattern: 0x8000).bitPattern == 0x8000_0000_0000_0000)
    }

    @Test
    func `every pattern widens to the value its fields state`() {
        var wrong: [UInt16] = []
        for pattern in Self.finiteMagnitudes {
            let exponent = Int(pattern >> 10)
            let fraction = Double(pattern & 0x3FF)
            let value =
                exponent == 0
                ? fraction * 0x1p-24
                : Double(sign: .plus, exponent: exponent - 25, significand: 1024 + fraction)
            if Binary16.double(bitPattern: pattern) != value { wrong.append(pattern) }
            if Binary16.float(bitPattern: pattern) != Float(value) { wrong.append(pattern) }
            if Binary16.double(bitPattern: pattern | 0x8000).bitPattern != (-value).bitPattern { wrong.append(pattern) }
            if Binary16.float(bitPattern: pattern | 0x8000).bitPattern != (-Float(value)).bitPattern {
                wrong.append(pattern)
            }
        }
        #expect(wrong == [])
    }

    @Test
    func `all patterns come back from Float and from Double`() {
        var wrong: [UInt16] = []
        for pattern in UInt16.min...UInt16.max {
            let float = Binary16.float(bitPattern: pattern)
            let double = Binary16.double(bitPattern: pattern)
            if Binary16.bitPattern(rounding: float) != pattern { wrong.append(pattern) }
            if Binary16.bitPattern(rounding: double) != pattern { wrong.append(pattern) }
            if Binary16.bitPattern(exactly: float) != pattern { wrong.append(pattern) }
            if Binary16.bitPattern(exactly: double) != pattern { wrong.append(pattern) }
        }
        #expect(wrong == [])
    }

    @Test
    func `a NaN keeps its sign, its kind and the leading bits of its payload`() {
        #expect(Binary16.float(bitPattern: 0xFE01).bitPattern == 0xFFC0_2000)
        #expect(Binary16.double(bitPattern: 0xFE01).bitPattern == 0xFFF8_0400_0000_0000)
        #expect(Binary16.float(bitPattern: 0x7D01).isSignalingNaN)
        #expect(Binary16.double(bitPattern: 0x7D01).isSignalingNaN)

        let float = Float(bitPattern: 0xFFC0_2001)
        let double = Double(bitPattern: 0xFFF8_0400_0000_0001)
        #expect(Binary16.bitPattern(rounding: float) == 0xFE01)
        #expect(Binary16.bitPattern(rounding: double) == 0xFE01)
        #expect(Binary16.bitPattern(exactly: float) == nil)
        #expect(Binary16.bitPattern(exactly: double) == nil)
    }

    @Test
    func `a NaN whose payload does not fit stays a NaN`() {
        #expect(Binary16.bitPattern(rounding: Float(bitPattern: 0x7F80_0001)) == 0x7E00)
        #expect(Binary16.bitPattern(rounding: Double(bitPattern: 0xFFF0_0000_0000_0001)) == 0xFE00)
    }

    @Test
    func `each midpoint goes to the even neighbour and the values beside it to the nearest`() {
        var wrong: [UInt16] = []
        for lower in Self.finiteMagnitudes {
            let upper = lower + 1
            let above = upper == 0x7C00 ? 65536 : Binary16.double(bitPattern: upper)
            let midpoint = (Binary16.double(bitPattern: lower) + above) / 2
            let even = lower & 1 == 0 ? lower : upper
            let narrow = Float(midpoint)
            for sign: UInt16 in [0, 0x8000] {
                let direction: Double = sign == 0 ? 1 : -1
                let doubles = [(midpoint, even), (midpoint.nextDown, lower), (midpoint.nextUp, upper)]
                for (value, expected) in doubles {
                    if Binary16.bitPattern(rounding: value * direction) != expected | sign { wrong.append(lower) }
                    if Binary16.bitPattern(exactly: value * direction) != nil { wrong.append(lower) }
                }
                let floats = [(narrow, even), (narrow.nextDown, lower), (narrow.nextUp, upper)]
                for (value, expected) in floats {
                    let signed = value * Float(direction)
                    if Binary16.bitPattern(rounding: signed) != expected | sign { wrong.append(lower) }
                    if Binary16.bitPattern(exactly: signed) != nil { wrong.append(lower) }
                }
            }
        }
        #expect(wrong == [])
    }

    @Test
    func `a Double is rounded once, not first to Float`() {
        let value = 2049.000_000_001
        #expect(Binary16.bitPattern(rounding: value) == 0x6801)
        #expect(Binary16.bitPattern(rounding: Float(value)) == 0x6800)
    }

    @Test
    func `values far outside the range become infinity or a signed zero`() {
        #expect(Binary16.bitPattern(rounding: Double.greatestFiniteMagnitude) == 0x7C00)
        #expect(Binary16.bitPattern(rounding: -Float.greatestFiniteMagnitude) == 0xFC00)
        #expect(Binary16.bitPattern(rounding: Double.leastNonzeroMagnitude) == 0x0000)
        #expect(Binary16.bitPattern(rounding: -Float.leastNonzeroMagnitude) == 0x8000)
        #expect(Binary16.bitPattern(exactly: Double.greatestFiniteMagnitude) == nil)
        #expect(Binary16.bitPattern(exactly: -Float.leastNonzeroMagnitude) == nil)
        #expect(Binary16.bitPattern(exactly: -0.0 as Double) == 0x8000)
        #expect(Binary16.bitPattern(exactly: Float.infinity) == 0x7C00)
    }

    #if !((os(macOS) || targetEnvironment(macCatalyst)) && arch(x86_64))
        @Test
        func `every pattern widens as Float16 does, which quiets a signaling NaN`() {
            var wrong: [UInt16] = []
            for pattern in UInt16.min...UInt16.max {
                let half = Float16(bitPattern: pattern)
                let quiet = half.isSignalingNaN ? pattern | 0x0200 : pattern
                if Binary16.float(bitPattern: quiet).bitPattern != Float(half).bitPattern { wrong.append(pattern) }
                if Binary16.double(bitPattern: quiet).bitPattern != Double(half).bitPattern { wrong.append(pattern) }
            }
            #expect(wrong == [])
        }

        @Test
        func `values across every exponent narrow as Float16 does`() {
            var wrong: [UInt64] = []
            for high in UInt64(0)...0xFFFF {
                for low: UInt64 in [0, 1, 0x0000_8000_0000_0000, 0x0000_FFFF_FFFF_FFFF] {
                    let double = Double(bitPattern: high << 48 | low)
                    let float = Float(bitPattern: UInt32(high << 16 | low >> 32))
                    if !double.isSignalingNaN, Binary16.bitPattern(rounding: double) != Float16(double).bitPattern {
                        wrong.append(high)
                    }
                    if !float.isSignalingNaN, Binary16.bitPattern(rounding: float) != Float16(float).bitPattern {
                        wrong.append(high)
                    }
                }
            }
            #expect(wrong == [])
        }
    #endif
}
