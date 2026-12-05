extension IEEE.`754`.Exceptions {

    public enum Flag: Sendable, Equatable, CaseIterable {

        case invalid

        case divisionByZero

        case overflow

        case underflow

        case inexact
    }
}

extension IEEE.`754`.Exceptions.Flag: CustomStringConvertible {
    public var description: String {
        switch self {
        case .invalid: return "invalid"
        case .divisionByZero: return "divisionByZero"
        case .overflow: return "overflow"
        case .underflow: return "underflow"
        case .inexact: return "inexact"
        }
    }
}
