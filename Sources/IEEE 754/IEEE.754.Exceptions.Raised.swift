extension IEEE.`754`.Exceptions {

    public struct Raised: Sendable {
        @usableFromInline
        internal init() {}
    }

    public static var raised: Raised { Raised() }
}

extension IEEE.`754`.Exceptions.Raised {

    @inlinable
    public var any: Bool {
        IEEE.`754`.Exceptions.Flag.allCases.contains { IEEE.`754`.Exceptions.test($0) }
    }

    @inlinable
    public var flags: [IEEE.`754`.Exceptions.Flag] {
        IEEE.`754`.Exceptions.Flag.allCases.filter { IEEE.`754`.Exceptions.test($0) }
    }
}

extension IEEE.`754`.Exceptions.Raised: Swift.Equatable {}
extension IEEE.`754`.Exceptions.Raised: Swift.Hashable {}
