extension IEEE.`754`.Comparison.Predicate {

    public enum OrderingMode: Sendable, Equatable {

        case less(orEqual: Bool)

        case greater(orEqual: Bool)
    }
}

extension IEEE.`754`.Comparison.Predicate.OrderingMode: Swift.Hashable {}
