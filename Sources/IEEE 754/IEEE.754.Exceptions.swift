import Synchronization
import _Concurrency

extension IEEE.`754` {

    public enum Exceptions {}
}

extension IEEE.`754`.Exceptions {

    @TaskLocal
    static var state = ExceptionState()
}

extension IEEE.`754`.Exceptions {

    public static func withClearFlags<Result, Failure: Swift::Error>(
        _ operation: () throws(Failure) -> Result
    ) throws(Failure) -> Result {
        let result: Swift.Result<Result, Failure> = $state.withValue(ExceptionState()) {
            do throws(Failure) { return .success(try operation()) } catch { return .failure(error) }
        }
        switch result {
        case .success(let value): return value
        case .failure(let error): throw error
        }
    }

    public static func withClearFlags<Result, Failure: Swift::Error>(
        _ operation: () async throws(Failure) -> Result
    ) async throws(Failure) -> Result {
        let result: Swift.Result<Result, Failure> = await $state.withValue(ExceptionState()) {
            do throws(Failure) { return .success(try await operation()) } catch { return .failure(error) }
        }
        switch result {
        case .success(let value): return value
        case .failure(let error): throw error
        }
    }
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
