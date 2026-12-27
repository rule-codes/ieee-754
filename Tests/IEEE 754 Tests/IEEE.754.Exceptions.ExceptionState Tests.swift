import Testing

@testable import IEEE_754

@Suite
struct `IEEE.754.Exceptions.ExceptionState Tests` {
    @Test
    func `a scope of clear flags keeps them apart from the flags around it`() async {
        IEEE.`754`.Exceptions.withClearFlags {
            IEEE.`754`.Exceptions.raise(.overflow)
            IEEE.`754`.Exceptions.withClearFlags {
                #expect(!IEEE.`754`.Exceptions.overflow)
                IEEE.`754`.Exceptions.raise(.inexact)
            }
            #expect(IEEE.`754`.Exceptions.overflow)
            #expect(!IEEE.`754`.Exceptions.inexact)
        }
    }

    @Test
    func `a child task raises into the flags of its scope`() async {
        await IEEE.`754`.Exceptions.withClearFlags {
            async let child: Void = IEEE.`754`.Exceptions.raise(.underflow)
            await child
            #expect(IEEE.`754`.Exceptions.underflow)
        }
    }

    struct Stop: Swift::Error {}

    @Test
    func `an error leaves a scope of clear flags as it was thrown`() async {
        #expect(throws: Stop.self) {
            try IEEE.`754`.Exceptions.withClearFlags { () throws(Stop) in throw Stop() }
        }
        await #expect(throws: Stop.self) {
            try await IEEE.`754`.Exceptions.withClearFlags { () async throws(Stop) in
                throw Stop()
            }
        }
    }

    @Test
    func `a task added to a group in a scope raises into the flags of that scope`() async {
        await IEEE.`754`.Exceptions.withClearFlags {
            await withTaskGroup(of: Void.self) { group in
                IEEE.`754`.Exceptions.withClearFlags {
                    group.addTask {
                        IEEE.`754`.Exceptions.raise(.overflow)
                        #expect(IEEE.`754`.Exceptions.raised.flags == [.overflow])
                    }
                }
                await group.waitForAll()
            }
            #expect(!IEEE.`754`.Exceptions.raised.any)
        }
    }
}
