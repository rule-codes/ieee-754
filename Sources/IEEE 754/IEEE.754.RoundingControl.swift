#if IEEE_754_SHIMS
    import IEEE_754_Shims

    extension IEEE.`754` {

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
            let isSet = ieee754_set_rounding_mode(mode.cValue) == 0
            precondition(isSet)
            defer {
                let isRestored = ieee754_set_rounding_mode(originalMode.cValue) == 0
                precondition(isRestored)
            }
            return try body()
        }
    }

#endif
