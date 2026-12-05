#if IEEE_754_SHIMS
    import IEEE_754_Shims

    extension IEEE.`754` {

        @frozen
        public enum RoundingControl {}
    }

    extension IEEE.`754`.RoundingControl {

        public static func get() -> Mode {
            let cMode = ieee754_get_rounding_mode()
            return Mode(cValue: cMode)
        }

        public static func set(_ mode: Mode) throws(Error) {
            let result = ieee754_set_rounding_mode(mode.cValue)
            if result != 0 {
                throw Error.setFailed
            }
        }

        public static func withMode<T, E: Swift::Error>(
            _ mode: Mode,
            _ body: () throws(E) -> T
        ) throws(E) -> T {
            let originalMode = get()
            do {
                try set(mode)
            } catch {
                preconditionFailure("The requested IEEE 754 rounding mode is unsupported")
            }
            defer {
                do {
                    try set(originalMode)
                } catch {
                    preconditionFailure("The original IEEE 754 rounding mode could not be restored")
                }
            }
            return try body()
        }
    }

#endif
