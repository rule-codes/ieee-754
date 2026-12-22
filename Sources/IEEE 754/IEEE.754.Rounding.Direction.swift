extension IEEE.`754`.Rounding {

    public enum Direction: Sendable, Equatable {

        case towardInfinity(Sign)

        case towardZero

        case toNearest(TieBreaking)
    }
}

extension IEEE.`754`.Rounding.Direction: Swift.Hashable {}
