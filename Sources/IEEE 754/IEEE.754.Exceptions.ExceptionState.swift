public import Synchronization

extension IEEE.`754`.Exceptions {

    @usableFromInline
    final class ExceptionState: Sendable {
        @usableFromInline
        let state: Mutex<Flags> = Mutex(Flags())

        @usableFromInline
        init() {}
    }
}
