extension IEEE.`754` {

    public enum Scaling {}
}

extension IEEE.`754`.Scaling {

    @inlinable
    public static func scaleB(_ value: Double, _ n: some BinaryInteger) -> Double {

        if value.isNaN || value.isInfinite || value.isZero {
            return value
        }

        return Double(sign: .plus, exponent: Int(clamping: n), significand: value)
    }

    @inlinable
    public static func logB(_ value: Double) -> Double.Exponent {
        if value.isNaN {
            return Int.max
        }
        if value.isInfinite {
            return Int.max
        }
        if value.isZero {
            return Int.min
        }

        return value.exponent
    }

    @inlinable
    public static func exponent(_ value: Double) -> Double {
        if value.isNaN {
            return .nan
        }
        if value.isInfinite {
            return .infinity
        }
        if value.isZero {
            return -.infinity
        }

        return Double(value.exponent)
    }

    @inlinable
    public static func significand(_ value: Double) -> Double {
        value.significand
    }
}

extension IEEE.`754`.Scaling {

    @inlinable
    public static func scaleB(_ value: Float, _ n: some BinaryInteger) -> Float {
        if value.isNaN || value.isInfinite || value.isZero {
            return value
        }

        return Float(sign: .plus, exponent: Int(clamping: n), significand: value)
    }

    @inlinable
    public static func logB(_ value: Float) -> Float.Exponent {
        if value.isNaN {
            return Int.max
        }
        if value.isInfinite {
            return Int.max
        }
        if value.isZero {
            return Int.min
        }

        return value.exponent
    }

    @inlinable
    public static func exponent(_ value: Float) -> Float {
        if value.isNaN {
            return .nan
        }
        if value.isInfinite {
            return .infinity
        }
        if value.isZero {
            return -.infinity
        }

        return Float(value.exponent)
    }

    @inlinable
    public static func significand(_ value: Float) -> Float {
        value.significand
    }
}
