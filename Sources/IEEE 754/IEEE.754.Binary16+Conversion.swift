extension IEEE.`754`.Binary16 {

    @inlinable
    public static func float(bitPattern: UInt16) -> Float {
        widened(bitPattern)
    }

    @inlinable
    public static func double(bitPattern: UInt16) -> Double {
        widened(bitPattern)
    }

    @inlinable
    public static func bitPattern(rounding value: Float) -> UInt16 {
        narrowed(value)
    }

    @inlinable
    public static func bitPattern(rounding value: Double) -> UInt16 {
        narrowed(value)
    }

    @inlinable
    public static func bitPattern(exactly value: Float) -> UInt16? {
        let bitPattern = narrowed(value)
        return float(bitPattern: bitPattern).bitPattern == value.bitPattern ? bitPattern : nil
    }

    @inlinable
    public static func bitPattern(exactly value: Double) -> UInt16? {
        let bitPattern = narrowed(value)
        return double(bitPattern: bitPattern).bitPattern == value.bitPattern ? bitPattern : nil
    }
}

extension IEEE.`754`.Binary16 {

    @usableFromInline
    static let signMask: UInt16 = 0x8000

    @usableFromInline
    static let infinityPattern: UInt16 = 0x7C00

    @usableFromInline
    static let quietBit: UInt16 = 0x0200

    @usableFromInline
    static let significandMask: UInt16 = 0x03FF

    @inlinable
    static func widened<Value: BinaryFloatingPoint>(_ bitPattern: UInt16) -> Value
    where Value.RawSignificand: FixedWidthInteger, Value.RawExponent == UInt {
        let sign: FloatingPointSign = bitPattern & signMask == 0 ? .plus : .minus
        let exponent = Int((bitPattern & infinityPattern) >> significandBits)
        let significand = bitPattern & significandMask
        let bias = Int(Value(1).exponentBitPattern)

        if exponent == 0 {
            guard significand != 0 else {
                return Value(sign: sign, exponentBitPattern: 0, significandBitPattern: 0)
            }
            let leading = bitSize - 1 - significand.leadingZeroBitCount
            let fraction = significand ^ (1 << leading)
            return Value(
                sign: sign,
                exponentBitPattern: UInt(bias + emin - significandBits + leading),
                significandBitPattern: Value.RawSignificand(fraction) << (Value.significandBitCount - leading)
            )
        }

        return Value(
            sign: sign,
            exponentBitPattern: exponent == maxExponent
                ? Value.infinity.exponentBitPattern
                : UInt(bias - exponentBias + exponent),
            significandBitPattern: Value.RawSignificand(significand) << (Value.significandBitCount - significandBits)
        )
    }

    @inlinable
    static func narrowed<Value: BinaryFloatingPoint>(_ value: Value) -> UInt16
    where Value.RawSignificand: FixedWidthInteger, Value.RawExponent == UInt {
        let sign: UInt16 = value.sign == .minus ? signMask : 0
        let fraction = value.significandBitPattern
        let excess = Value.significandBitCount - significandBits

        if value.exponentBitPattern == Value.infinity.exponentBitPattern {
            guard fraction != 0 else { return sign | infinityPattern }
            let kept = UInt16(fraction >> excess)
            return sign | infinityPattern | (kept == 0 ? quietBit : kept)
        }

        let exponent = Int(value.exponentBitPattern) - Int(Value(1).exponentBitPattern) + exponentBias
        guard exponent < maxExponent else { return sign | infinityPattern }

        let dropped = excess + max(0, 1 - exponent)
        guard dropped <= Value.significandBitCount + 1 else { return sign }

        let significand = fraction | (1 << Value.significandBitCount)
        let kept = UInt16(significand >> dropped)
        let half: Value.RawSignificand = 1 << (dropped - 1)
        let remainder = significand & ((1 << dropped) - 1)
        let roundsUp = remainder > half || (remainder == half && kept & 1 == 1)
        let base = UInt16(max(0, exponent - 1)) << significandBits
        return sign | (base + kept + (roundsUp ? 1 : 0))
    }
}
