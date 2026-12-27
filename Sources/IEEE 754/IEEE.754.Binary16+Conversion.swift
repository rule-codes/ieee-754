extension IEEE.`754`.Binary16 {

    @inlinable
    public static func float(bitPattern: UInt16) -> Float {
        let sign = UInt32(bitPattern & signMask) << 16
        let exponent = bitPattern & infinityPattern
        let significand = UInt32(bitPattern & significandMask)

        let magnitude =
            switch exponent {
            case 0: (Float(significand) * 0x1p-24).bitPattern
            case infinityPattern: Float.infinity.bitPattern | significand << 13
            default: (UInt32(exponent) << 13 | significand << 13) &+ 112 << 23
            }
        return Float(bitPattern: sign | magnitude)
    }

    @inlinable
    public static func double(bitPattern: UInt16) -> Double {
        let sign = UInt64(bitPattern & signMask) << 48
        let exponent = bitPattern & infinityPattern
        let significand = UInt64(bitPattern & significandMask)

        let magnitude =
            switch exponent {
            case 0: (Double(significand) * 0x1p-24).bitPattern
            case infinityPattern: Double.infinity.bitPattern | significand << 42
            default: (UInt64(exponent) << 42 | significand << 42) &+ 1008 << 52
            }
        return Double(bitPattern: sign | magnitude)
    }

    @inlinable
    public static func bitPattern(rounding value: Float) -> UInt16 {
        let magnitude = UInt64(value.magnitude.bitPattern) << 29
        let isFinite = value.isFinite
        return narrowed(
            magnitude: magnitude &+ (isFinite ? 896 : 1792) << 52,
            sign: UInt16(truncatingIfNeeded: value.bitPattern >> 16) & signMask
        )
    }

    @inlinable
    public static func bitPattern(rounding value: Double) -> UInt16 {
        narrowed(
            magnitude: value.magnitude.bitPattern,
            sign: UInt16(truncatingIfNeeded: value.bitPattern >> 48) & signMask
        )
    }

    @inlinable
    public static func bitPattern(exactly value: Float) -> UInt16? {
        let bitPattern = bitPattern(rounding: value)
        return float(bitPattern: bitPattern).bitPattern == value.bitPattern ? bitPattern : nil
    }

    @inlinable
    public static func bitPattern(exactly value: Double) -> UInt16? {
        let bitPattern = bitPattern(rounding: value)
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
    static func narrowed(magnitude: UInt64, sign: UInt16) -> UInt16 {
        if magnitude > Double.infinity.bitPattern {
            let kept = UInt16(truncatingIfNeeded: magnitude >> 42) & significandMask
            return sign | infinityPattern | (kept == 0 ? quietBit : kept)
        }

        let exponent = magnitude >> 52
        if exponent > 1008 {
            let largest = min(magnitude, (0x1p16 as Double).bitPattern)
            return sign | rounded(largest &- 1008 << 52, dropping: 42)
        }

        let fraction = magnitude & (1 << 52 &- 1)
        return sign | rounded(fraction | 1 << 52, dropping: min(1051 &- exponent, 54))
    }

    @inlinable
    static func rounded(_ significand: UInt64, dropping count: UInt64) -> UInt16 {
        let kept = UInt16(truncatingIfNeeded: significand >> count)
        let half: UInt64 = 1 << (count &- 1)
        let remainder = significand & (1 << count &- 1)
        let roundsUp = remainder > half || (remainder == half && kept & 1 == 1)
        return kept &+ (roundsUp ? 1 : 0)
    }
}
