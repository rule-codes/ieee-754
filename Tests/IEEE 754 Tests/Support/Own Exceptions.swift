import IEEE_754
import Testing

struct OwnExceptions: TestTrait, TestScoping {
    @concurrent
    func provideScope(
        for test: Test,
        testCase: Test.Case?,
        performing function: @concurrent @Sendable () async throws -> Void
    ) async throws {
        try await IEEE.`754`.Exceptions.withClearFlags(function)
    }
}

extension Trait where Self == OwnExceptions {
    static var ownExceptions: Self { OwnExceptions() }
}
