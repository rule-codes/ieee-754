extension IEEE.`754` {

    public enum Comparison {}
}

extension IEEE.`754`.Comparison {

    @inlinable
    public static func isEqual(_ lhs: Double, _ rhs: Double) -> Bool {
        compare(lhs, rhs, using: .equality(.equal))
    }

    @inlinable
    public static func isNotEqual(_ lhs: Double, _ rhs: Double) -> Bool {
        compare(lhs, rhs, using: .equality(.notEqual))
    }

    @inlinable
    public static func isLess(_ lhs: Double, _ rhs: Double) -> Bool {
        compare(lhs, rhs, using: .ordering(.less(orEqual: false)))
    }

    @inlinable
    public static func isLessEqual(_ lhs: Double, _ rhs: Double) -> Bool {
        compare(lhs, rhs, using: .ordering(.less(orEqual: true)))
    }

    @inlinable
    public static func isGreater(_ lhs: Double, _ rhs: Double) -> Bool {
        compare(lhs, rhs, using: .ordering(.greater(orEqual: false)))
    }

    @inlinable
    public static func isGreaterEqual(_ lhs: Double, _ rhs: Double) -> Bool {
        compare(lhs, rhs, using: .ordering(.greater(orEqual: true)))
    }

    @inlinable
    public static func totalOrder(_ lhs: Double, _ rhs: Double) -> Bool {
        lhs.isTotallyOrdered(belowOrEqualTo: rhs)
    }

    @inlinable
    public static func totalOrderMag(_ lhs: Double, _ rhs: Double) -> Bool {
        lhs.magnitude.isTotallyOrdered(belowOrEqualTo: rhs.magnitude)
    }
}

extension IEEE.`754`.Comparison {

    @inlinable
    public static func isEqual(_ lhs: Float, _ rhs: Float) -> Bool {
        compare(lhs, rhs, using: .equality(.equal))
    }

    @inlinable
    public static func isNotEqual(_ lhs: Float, _ rhs: Float) -> Bool {
        compare(lhs, rhs, using: .equality(.notEqual))
    }

    @inlinable
    public static func isLess(_ lhs: Float, _ rhs: Float) -> Bool {
        compare(lhs, rhs, using: .ordering(.less(orEqual: false)))
    }

    @inlinable
    public static func isLessEqual(_ lhs: Float, _ rhs: Float) -> Bool {
        compare(lhs, rhs, using: .ordering(.less(orEqual: true)))
    }

    @inlinable
    public static func isGreater(_ lhs: Float, _ rhs: Float) -> Bool {
        compare(lhs, rhs, using: .ordering(.greater(orEqual: false)))
    }

    @inlinable
    public static func isGreaterEqual(_ lhs: Float, _ rhs: Float) -> Bool {
        compare(lhs, rhs, using: .ordering(.greater(orEqual: true)))
    }

    @inlinable
    public static func totalOrder(_ lhs: Float, _ rhs: Float) -> Bool {
        lhs.isTotallyOrdered(belowOrEqualTo: rhs)
    }

    @inlinable
    public static func totalOrderMag(_ lhs: Float, _ rhs: Float) -> Bool {
        lhs.magnitude.isTotallyOrdered(belowOrEqualTo: rhs.magnitude)
    }
}
