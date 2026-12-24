import Product_Macro

#if IEEE_754_SHIMS
    import IEEE_754_Shims
#endif

extension Float.Exception {

    @Memberwise
    public struct State: Sendable, Equatable {

        public let invalid: Bool

        public let division: Bool

        public let overflow: Bool

        public let underflow: Bool

        public let inexact: Bool
    }
}

extension Float.Exception.State: Swift.Hashable {}
