#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IEEE_754
    import Testing

    extension Allocations {
        static let quietPayload: IEEE.`754`.Payload.NaNType = .quiet(payload: 1)
        static let direction: IEEE.`754`.NextOperations.Direction = .toward(.positiveInfinity)
        static let rounding: IEEE.`754`.Rounding.Direction = .towardZero
        static let minMax: IEEE.`754`.MinMax.Operation = .standard(.minimum)
        static let bytes: [UInt8] = [0, 0, 0, 0, 0, 0, 0xF8, 0x3F]
        static let halfBytes: [UInt8] = [0x3E, 0x00]
        static let floatBytes: [UInt8] = [0, 0, 0xC0, 0x3F]

        @Test
        func `payload encodes a Double and a Float without allocating`() {
            Self.record("IEEE.`754`.Payload.encode(_: NaNType)", expected: 0) {
                let double: Double = IEEE.`754`.Payload.encode(Self.quietPayload)
                Benchmark.consume(double)
            }
            Self.record("IEEE.`754`.Payload.encodeQuietNaN(payload: UInt32)", expected: 0) {
                Benchmark.consume(IEEE.`754`.Payload.encodeQuietNaN(payload: UInt32(1)))
            }
            Self.record("IEEE.`754`.Payload.encodeSignalingNaN(payload: UInt32)", expected: 0) {
                Benchmark.consume(IEEE.`754`.Payload.encodeSignalingNaN(payload: UInt32(1)))
            }
            Self.record("IEEE.`754`.Payload.encodeQuietNaN(payload: UInt64)", expected: 0) {
                Benchmark.consume(IEEE.`754`.Payload.encodeQuietNaN(payload: UInt64(1)))
            }
            Self.record("IEEE.`754`.Payload.encodeSignalingNaN(payload: UInt64)", expected: 0) {
                Benchmark.consume(IEEE.`754`.Payload.encodeSignalingNaN(payload: UInt64(1)))
            }
        }

        @Test
        func `next, round and min max do not allocate`() {
            Self.record("IEEE.`754`.NextOperations.next(_: Double, direction: Direction)", expected: 0) {
                Benchmark.consume(IEEE.`754`.NextOperations.next(1.5 as Double, direction: Self.direction))
            }
            Self.record("IEEE.`754`.NextOperations.next(_: Float, direction: Direction)", expected: 0) {
                Benchmark.consume(IEEE.`754`.NextOperations.next(1.5 as Float, direction: Self.direction))
            }
            Self.record("IEEE.`754`.Rounding.apply(_: Double, direction: Direction)", expected: 0) {
                Benchmark.consume(IEEE.`754`.Rounding.apply(1.5 as Double, direction: Self.rounding))
            }
            Self.record("IEEE.`754`.Rounding.apply(_: Float, direction: Direction)", expected: 0) {
                Benchmark.consume(IEEE.`754`.Rounding.apply(1.5 as Float, direction: Self.rounding))
            }
            Self.record(
                "IEEE.`754`.MinMax.apply(_: Double, _: Double, operation: Operation)",
                expected: 0
            ) {
                Benchmark.consume(IEEE.`754`.MinMax.apply(1.5 as Double, 2.5, operation: Self.minMax))
            }
            Self.record(
                "IEEE.`754`.MinMax.apply(_: Float, _: Float, operation: Operation)",
                expected: 0
            ) {
                Benchmark.consume(IEEE.`754`.MinMax.apply(1.5 as Float, 2.5, operation: Self.minMax))
            }
        }

        @Test
        func `conversions and scaling do not allocate`() {
            Self.record("IEEE.`754`.Conversions.intToDouble(_:)", expected: 0) {
                Benchmark.consume(IEEE.`754`.Conversions.intToDouble(3 as Int))
            }
            Self.record("IEEE.`754`.Conversions.intToFloat(_:)", expected: 0) {
                Benchmark.consume(IEEE.`754`.Conversions.intToFloat(3 as Int))
            }
            Self.record("IEEE.`754`.Scaling.scaleB(_: Double, _: some BinaryInteger)", expected: 0) {
                Benchmark.consume(IEEE.`754`.Scaling.scaleB(1.5 as Double, 3 as Int))
            }
            Self.record("IEEE.`754`.Scaling.scaleB(_: Float, _: some BinaryInteger)", expected: 0) {
                Benchmark.consume(IEEE.`754`.Scaling.scaleB(1.5 as Float, 3 as Int))
            }
        }

        @Test
        func `the Double and Float views do not allocate`() {
            let double = 1.5 as Double
            let float = 1.5 as Float
            Self.record("Double.IEEE754.bitPattern", expected: 0) {
                Benchmark.consume(double.ieee754.bitPattern)
            }
            Self.record("Double.IEEE754.bytes(endianness:)", expected: 1) {
                Benchmark.consume(double.ieee754.bytes(endianness: .big))
            }
            Self.record("Double.IEEE754.ceil", expected: 0) {
                Benchmark.consume(double.ieee754.ceil)
            }
            Self.record("Double.IEEE754.floor", expected: 0) {
                Benchmark.consume(double.ieee754.floor)
            }
            Self.record("Double.IEEE754.round", expected: 0) {
                Benchmark.consume(double.ieee754.round)
            }
            Self.record("Double.IEEE754.roundAwayFromZero", expected: 0) {
                Benchmark.consume(double.ieee754.roundAwayFromZero)
            }
            Self.record("Double.IEEE754.trunc", expected: 0) {
                Benchmark.consume(double.ieee754.trunc)
            }
            Self.record("Float.IEEE754.bitPattern", expected: 0) {
                Benchmark.consume(float.ieee754.bitPattern)
            }
            Self.record("Float.IEEE754.bytes(endianness:)", expected: 1) {
                Benchmark.consume(float.ieee754.bytes(endianness: .big))
            }
            Self.record("Float.IEEE754.ceil", expected: 0) {
                Benchmark.consume(float.ieee754.ceil)
            }
            Self.record("Float.IEEE754.floor", expected: 0) {
                Benchmark.consume(float.ieee754.floor)
            }
            Self.record("Float.IEEE754.round", expected: 0) {
                Benchmark.consume(float.ieee754.round)
            }
            Self.record("Float.IEEE754.roundAwayFromZero", expected: 0) {
                Benchmark.consume(float.ieee754.roundAwayFromZero)
            }
            Self.record("Float.IEEE754.trunc", expected: 0) {
                Benchmark.consume(float.ieee754.trunc)
            }
        }

        @Test
        func `a scope of clear flags allocates the state its tasks share`() {
            Self.record("IEEE.`754`.Exceptions.withClearFlags(_: () throws(Failure) -> Result)", expected: 1) {
                Benchmark.consume(IEEE.`754`.Exceptions.withClearFlags { 1 })
            }
        }

        @Test
        func `an async scope of clear flags allocates the state its tasks share`() {
            Self.record("IEEE.`754`.Exceptions.withClearFlags(_: () async throws(Failure) -> Result)", expected: 1) {
                Benchmark.consume(await IEEE.`754`.Exceptions.withClearFlags { 1 })
            }
        }

        @Test
        func `raised exceptions do not allocate`() {
            Self.record("IEEE.`754`.Exceptions.Raised.any", expected: 0) {
                Benchmark.consume(IEEE.`754`.Exceptions.raised.any)
            }
            Self.record("IEEE.`754`.Exceptions.Raised.flags", expected: 1) {
                Benchmark.consume(IEEE.`754`.Exceptions.raised.flags)
            }
        }

        @Test
        func `arrays read from bytes allocate one array`() {
            Self.record("[Double].init(bytes:endianness:)", expected: 1) {
                Benchmark.consume([Double](bytes: Self.bytes, endianness: .little))
            }
            Self.record("[Float].init(bytes:endianness:)", expected: 1) {
                Benchmark.consume([Float](bytes: Self.floatBytes, endianness: .little))
            }
        }

        @Test
        func `rounding control does not allocate`() throws {
            let mode = IEEE.`754`.RoundingControl.get()
            Self.record("IEEE.`754`.RoundingControl.set(_:)", expected: 0) {
                do throws(IEEE.`754`.RoundingControl.Error) {
                    try IEEE.`754`.RoundingControl.set(mode)
                } catch {
                    Issue.record(error)
                }
            }
            Self.record("IEEE.`754`.RoundingControl.withMode(_:_:)", expected: 0) {
                do throws(IEEE.`754`.RoundingControl.Error) {
                    Benchmark.consume(
                        try IEEE.`754`.RoundingControl.withMode(mode) { () throws(IEEE.`754`.RoundingControl.Error) in 1 }
                    )
                } catch {
                    Issue.record(error)
                }
            }
        }

        @Test
        func `binary16 bit pattern conversions do not allocate`() {
            Self.record("IEEE.`754`.Binary16.float(bitPattern:)", expected: 0) {
                Benchmark.consume(IEEE.`754`.Binary16.float(bitPattern: 0x3E00))
            }
            Self.record("IEEE.`754`.Binary16.double(bitPattern:)", expected: 0) {
                Benchmark.consume(IEEE.`754`.Binary16.double(bitPattern: 0x3E00))
            }
            Self.record("IEEE.`754`.Binary16.bitPattern(rounding: Float)", expected: 0) {
                Benchmark.consume(IEEE.`754`.Binary16.bitPattern(rounding: 1.5 as Float))
            }
            Self.record("IEEE.`754`.Binary16.bitPattern(rounding: Double)", expected: 0) {
                Benchmark.consume(IEEE.`754`.Binary16.bitPattern(rounding: 1.5 as Double))
            }
            Self.record("IEEE.`754`.Binary16.bitPattern(exactly: Float)", expected: 0) {
                Benchmark.consume(IEEE.`754`.Binary16.bitPattern(exactly: 1.5 as Float))
            }
            Self.record("IEEE.`754`.Binary16.bitPattern(exactly: Double)", expected: 0) {
                Benchmark.consume(IEEE.`754`.Binary16.bitPattern(exactly: 1.5 as Double))
            }
        }

        #if !((os(macOS) || targetEnvironment(macCatalyst)) && arch(x86_64))
            @Test
            func `Float16 conversions do not allocate`() {
                let half: Float16 = 1.5
                Self.record("IEEE.`754`.Binary16.bytes(from:endianness:)", expected: 1) {
                    Benchmark.consume(IEEE.`754`.Binary16.bytes(from: half, endianness: .big))
                }
                Self.record("IEEE.`754`.Binary16.value(from:endianness:)", expected: 0) {
                    Benchmark.consume(IEEE.`754`.Binary16.value(from: Self.halfBytes, endianness: .big))
                }
                Self.record("IEEE.`754`.Conversions.float16ToFloat(_:)", expected: 0) {
                    Benchmark.consume(IEEE.`754`.Conversions.float16ToFloat(half))
                }
                Self.record("IEEE.`754`.Conversions.float16ToDouble(_:)", expected: 0) {
                    Benchmark.consume(IEEE.`754`.Conversions.float16ToDouble(half))
                }
                Self.record("IEEE.`754`.Conversions.floatToFloat16(_:)", expected: 0) {
                    Benchmark.consume(IEEE.`754`.Conversions.floatToFloat16(1.5 as Float))
                }
                Self.record("IEEE.`754`.Conversions.doubleToFloat16(_:)", expected: 0) {
                    Benchmark.consume(IEEE.`754`.Conversions.doubleToFloat16(1.5 as Double))
                }
            }
        #endif
    }
#endif
