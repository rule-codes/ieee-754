#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IEEE_754
    import Testing

    extension Allocations {
        static let double: Double = 1.5
        static let float: Float = 1.5

        @Test
        func `bytes of a Double are one array`() {
            Self.record("[UInt8].init(_: Double, endianness: Binary.Endianness)", expected: 1) {
                Benchmark.consume([UInt8](Self.double, endianness: .big))
            }
        }

        @Test
        func `bytes of a Float are one array`() {
            Self.record("[UInt8].init(_: Float, endianness: Binary.Endianness)", expected: 1) {
                Benchmark.consume([UInt8](Self.float, endianness: .big))
            }
        }
    }
#endif
