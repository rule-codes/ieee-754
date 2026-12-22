extension IEEE.`754`.NextOperations {

    public enum Direction: Sendable, Equatable {

        case toward(Target)
    }
}

extension IEEE.`754`.NextOperations.Direction: Swift.Hashable {}
