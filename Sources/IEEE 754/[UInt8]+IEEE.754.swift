public import Binary

extension [UInt8] {

    public init(_ value: Double, endianness: Binary.Endianness = .little) {
        self = IEEE.`754`.Binary64.bytes(from: value, endianness: endianness)
    }

    public init(_ value: Float, endianness: Binary.Endianness = .little) {
        self = IEEE.`754`.Binary32.bytes(from: value, endianness: endianness)
    }
}
