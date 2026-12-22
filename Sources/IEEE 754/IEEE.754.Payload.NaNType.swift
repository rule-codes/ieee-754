extension IEEE.`754`.Payload {

    public enum NaNType: Sendable, Equatable {

        case quiet(payload: UInt64)

        case signaling(payload: UInt64)
    }
}

extension IEEE.`754`.Payload.NaNType: Swift.Hashable {}
