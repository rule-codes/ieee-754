public import Binary

extension [Double] {

    public init?<C: Swift::Collection>(bytes: C, endianness: Binary.Endianness = .little)
    where C.Element == UInt8 {
        let elementSize = 8
        let count = bytes.count
        guard count % elementSize == 0 else { return nil }

        var result: [Element] = []
        result.reserveCapacity(count / elementSize)

        var bitPattern: UInt64 = 0
        var filled = 0
        for byte in [UInt8](bytes) {
            switch endianness {
            case .little:
                bitPattern = bitPattern >> 8 | UInt64(byte) << 56

            case .big:
                bitPattern = bitPattern << 8 | UInt64(byte)
            }
            filled &+= 1
            if filled == elementSize {
                result.append(Element(bitPattern: bitPattern))
                filled = 0
            }
        }

        self = result
    }
}
