public import Synchronization

extension IEEE.`754`.Exceptions {

    @usableFromInline
    final class ExceptionState: Sendable {
        @usableFromInline
        let state: Atomic<UInt8> = Atomic(0)

        @usableFromInline
        init() {}
    }
}
