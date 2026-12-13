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

extension IEEE.`754`.Exceptions.Flag {
    @usableFromInline
    var bit: UInt8 {
        switch self {
        case .invalid: return 1 << 0
        case .divisionByZero: return 1 << 1
        case .overflow: return 1 << 2
        case .underflow: return 1 << 3
        case .inexact: return 1 << 4
        }
    }
}
