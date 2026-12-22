public import Binary

extension Double {

    public var ieee754: IEEE754 {
        IEEE754(double: self)
    }

    public struct IEEE754: Sendable {
        public let double: Double
    }
}

extension Double {

    @_transparent
    public init?(bytes: [UInt8], endianness: Binary.Endianness = .little) {
        guard let value = IEEE.`754`.Binary64.value(from: bytes, endianness: endianness) else {
            return nil
        }
        self = value
    }
}

extension Double {

    @_transparent
    public func bytes(endianness: Binary.Endianness = .little) -> [UInt8] {
        IEEE.`754`.Binary64.bytes(from: self, endianness: endianness)
    }
}

extension Double {

    @_transparent
    public static func ieee754(
        _ bytes: [UInt8],
        endianness: Binary.Endianness = .little
    ) -> Double? {
        IEEE.`754`.Binary64.value(from: bytes, endianness: endianness)
    }
}

extension Double.IEEE754 {

    @_transparent
    public func bytes(endianness: Binary.Endianness = .little) -> [UInt8] {
        IEEE.`754`.Binary64.bytes(from: double, endianness: endianness)
    }

    @_transparent
    public var bitPattern: UInt64 {
        double.bitPattern
    }
}

extension Double.IEEE754: Swift.Equatable {}
extension Double.IEEE754: Swift.Hashable {}
