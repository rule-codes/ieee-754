import Dependency
import Testing

@testable import IEEE_754

@Suite
struct `IEEE.754.Exceptions.ExceptionState Tests` {
    @Test
    func `a test context keeps flags of its own, apart from those of the process`() {
        Dependency.Scope.with(mode: .test) {
            #expect(IEEE.`754`.Exceptions.state !== IEEE.`754`.Exceptions.ExceptionState._global)
            #expect(IEEE.`754`.Exceptions.state === IEEE.`754`.Exceptions.state)
        }
        Dependency.Scope.with(mode: .live) {
            #expect(IEEE.`754`.Exceptions.state === IEEE.`754`.Exceptions.ExceptionState._global)
        }
    }
}
