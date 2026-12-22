extension IEEE.`754`.NextOperations.Direction {

    public enum Target: Sendable, Equatable {

        case positiveInfinity

        case negativeInfinity

        case value(Double)
    }
}

extension IEEE.`754`.NextOperations.Direction.Target {

    public static func == (lhs: Self, rhs: Self) -> Bool {
        switch (lhs, rhs) {
        case (.positiveInfinity, .positiveInfinity):
            return true

        case (.negativeInfinity, .negativeInfinity):
            return true

        case (.value(let l), .value(let r)):
            return l.bitPattern == r.bitPattern

        default:
            return false
        }
    }
}

extension IEEE.`754`.NextOperations.Direction.Target: Swift.Hashable {}
