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

        public static func set(_ mode: Mode) {
            ieee754_set_rounding_mode(mode.cValue)
        }

        public static func withMode<T, E: Swift::Error>(
            _ mode: Mode,
            _ body: () throws(E) -> T
        ) throws(E) -> T {
            let originalMode = get()
            set(mode)
            defer { set(originalMode) }
            return try body()
        }
    }

#endif
