extension IEEE.`754`.Classification {

    public enum NumberClass: Sendable, Equatable {

        case nan(NaN)

        case positive(Finite)

        case negative(Finite)
    }
}

extension IEEE.`754`.Classification.NumberClass: Swift.Hashable {}
