extension IEEE.`754`.Comparison {

    public enum Predicate: Sendable, Equatable {

        case equality(EqualityMode)

        case ordering(OrderingMode)
    }

    @inlinable
    public static func compare(_ lhs: Double, _ rhs: Double, using predicate: Predicate) -> Bool {
        switch predicate {
        case .equality(.equal):
            return lhs == rhs

        case .equality(.notEqual):
            return lhs != rhs

        case .ordering(.less(orEqual: false)):
            return lhs < rhs

        case .ordering(.less(orEqual: true)):
            return lhs <= rhs

        case .ordering(.greater(orEqual: false)):
            return lhs > rhs

        case .ordering(.greater(orEqual: true)):
            return lhs >= rhs
        }
    }

    @inlinable
    public static func compare(_ lhs: Float, _ rhs: Float, using predicate: Predicate) -> Bool {
        switch predicate {
        case .equality(.equal):
            return lhs == rhs

        case .equality(.notEqual):
            return lhs != rhs

        case .ordering(.less(orEqual: false)):
            return lhs < rhs

        case .ordering(.less(orEqual: true)):
            return lhs <= rhs

        case .ordering(.greater(orEqual: false)):
            return lhs > rhs

        case .ordering(.greater(orEqual: true)):
            return lhs >= rhs
        }
    }
}

extension IEEE.`754`.Comparison.Predicate: Swift.Hashable {}
