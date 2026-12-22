#if !((os(macOS) || targetEnvironment(macCatalyst)) && arch(x86_64))
    import Binary
    import IEEE_754
    import Testing

    @Suite
    struct `IEEE.754.Binary16+Bytes Tests` {
        typealias Binary16 = IEEE.`754`.Binary16

        static let values: [(Float16, [UInt8])] = [
            (1, [0x3C, 0x00]), (-2, [0xC0, 0x00]), (-0.0, [0x80, 0x00]), (.infinity, [0x7C, 0x00]),
            (.greatestFiniteMagnitude, [0x7B, 0xFF]), (.leastNonzeroMagnitude, [0x00, 0x01]),
        ]

        @Test(arguments: values)
        func `a number is written as its two bytes in either order and read back`(value: Float16, big: [UInt8]) {
            let little: [UInt8] = big.reversed()
            #expect(Binary16.bytes(from: value, endianness: .big) == big)
            #expect(Binary16.bytes(from: value) == little)
            #expect(Binary16.value(from: big, endianness: .big)?.bitPattern == value.bitPattern)
            #expect(Binary16.value(from: little)?.bitPattern == value.bitPattern)
        }

        @Test
        func `another number of bytes than two is not a number`() {
            #expect(Binary16.value(from: []) == nil)
            #expect(Binary16.value(from: [0x3C]) == nil)
            #expect(Binary16.value(from: [0x3C, 0, 0]) == nil)
        }

        @Test
        func `a half is widened exactly`() {
            for value: Float16 in [.leastNonzeroMagnitude, 0x1.554p-2, 65504, -Float16.infinity] {
                #expect(Float16(exactly: IEEE.`754`.Conversions.float16ToFloat(value)) == value)
                #expect(Float16(exactly: IEEE.`754`.Conversions.float16ToDouble(value)) == value)
            }
            #expect(IEEE.`754`.Conversions.float16ToFloat(.nan).isNaN)
            #expect(IEEE.`754`.Conversions.float16ToDouble(.nan).isNaN)
        }

        @Test
        func `narrowing to a half rounds a tie to even and overflows to infinity`() {
            #expect(IEEE.`754`.Conversions.floatToFloat16(2049) == 2048)
            #expect(IEEE.`754`.Conversions.floatToFloat16(2051) == 2052)
            #expect(IEEE.`754`.Conversions.floatToFloat16(65520) == .infinity)
            #expect(IEEE.`754`.Conversions.doubleToFloat16(2049) == 2048)
            #expect(IEEE.`754`.Conversions.doubleToFloat16(2049.000_000_001) == 2050)
            #expect(IEEE.`754`.Conversions.doubleToFloat16(-65520) == -Float16.infinity)
        }
    }
#endif
