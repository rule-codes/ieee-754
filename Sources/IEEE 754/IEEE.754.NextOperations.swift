extension IEEE.`754` {

    public enum NextOperations {}
}

extension IEEE.`754`.NextOperations {

    @inlinable
    public static func next(_ value: Double, direction: Direction) -> Double {
        switch direction {
        case .toward(.positiveInfinity):
            return value.nextUp

        case .toward(.negativeInfinity):
            return value.nextDown

        case .toward(.value(let target)):
            return nextAfter(value, toward: target)
        }
    }

    @inlinable
    public static func next(_ value: Float, direction: Direction) -> Float {
        switch direction {
        case .toward(.positiveInfinity):
            return value.nextUp

        case .toward(.negativeInfinity):
            return value.nextDown

        case .toward(.value(let target)):
            let widened = Double(value)
            if target.isNaN || widened == target {
                return nextAfter(value, toward: Float(target))
            }
            return nextAfter(value, toward: widened < target ? .infinity : -.infinity)
        }
    }
}

extension IEEE.`754`.NextOperations {

    @inlinable
    public static func nextUp(_ value: Double) -> Double {
        next(value, direction: .toward(.positiveInfinity))
    }

    @inlinable
    public static func nextDown(_ value: Double) -> Double {
        next(value, direction: .toward(.negativeInfinity))
    }

    @inlinable
    public static func nextAfter(_ value: Double, toward target: Double) -> Double {

        if value.isNaN || target.isNaN {
            return .nan
        }

        if value == target {

            if value.isZero && target.isZero && value.sign != target.sign {

                return target
            }
            return value
        }

        return value < target ? value.nextUp : value.nextDown
    }
}

extension IEEE.`754`.NextOperations {

    @inlinable
    public static func nextUp(_ value: Float) -> Float {
        next(value, direction: .toward(.positiveInfinity))
    }

    @inlinable
    public static func nextDown(_ value: Float) -> Float {
        next(value, direction: .toward(.negativeInfinity))
    }

    @inlinable
    public static func nextAfter(_ value: Float, toward target: Float) -> Float {
        if value.isNaN || target.isNaN {
            return .nan
        }

        if value == target {
            if value.isZero && target.isZero && value.sign != target.sign {
                return target
            }
            return value
        }

        return value < target ? value.nextUp : value.nextDown
    }
}
