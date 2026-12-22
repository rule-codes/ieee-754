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
}
