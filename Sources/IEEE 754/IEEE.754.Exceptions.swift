public import Dependency
import Synchronization

extension IEEE.`754` {

    public enum Exceptions {}
}

extension IEEE.`754`.Exceptions {

    @usableFromInline
    static var state: ExceptionState {
        Dependency.Scope[ExceptionState.self]
    }
}

extension IEEE.`754`.Exceptions.ExceptionState {
    @usableFromInline
    static let _global = IEEE.`754`.Exceptions.ExceptionState()
}

extension IEEE.`754`.Exceptions.ExceptionState: Dependency.Key {
    @usableFromInline
    typealias Value = IEEE.`754`.Exceptions.ExceptionState

    @usableFromInline
    static var liveValue: IEEE.`754`.Exceptions.ExceptionState { _global }

    @usableFromInline
    static var testValue: IEEE.`754`.Exceptions.ExceptionState { .init() }
}

extension IEEE.`754`.Exceptions.ExceptionState {
    @usableFromInline
    func set(_ flag: IEEE.`754`.Exceptions.Flag) {
        state.bitwiseOr(flag.bit, ordering: .relaxed)
    }

    @usableFromInline
    func clear(_ flag: IEEE.`754`.Exceptions.Flag) {
        state.bitwiseAnd(~flag.bit, ordering: .relaxed)
    }

    @usableFromInline
    func get(_ flag: IEEE.`754`.Exceptions.Flag) -> Bool {
        state.load(ordering: .relaxed) & flag.bit != 0
    }

    @usableFromInline
    func clearAll() {
        state.store(0, ordering: .relaxed)
    }
}

extension IEEE.`754`.Exceptions {

    public static func raise(_ flag: Flag) {
        state.set(flag)
    }

    public static func test(_ flag: Flag) -> Bool {
        state.get(flag)
    }

    public static func clear(_ flag: Flag) {
        state.clear(flag)
    }

    public static func clear() {
        state.clearAll()
    }

}

extension IEEE.`754`.Exceptions {

    @inlinable
    public static var invalidOperation: Bool {
        test(.invalid)
    }

    @inlinable
    public static var divisionByZero: Bool {
        test(.divisionByZero)
    }

    @inlinable
    public static var overflow: Bool {
        test(.overflow)
    }

    @inlinable
    public static var underflow: Bool {
        test(.underflow)
    }

    @inlinable
    public static var inexact: Bool {
        test(.inexact)
    }
}
