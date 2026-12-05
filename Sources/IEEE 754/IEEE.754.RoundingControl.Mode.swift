#if IEEE_754_SHIMS
    import IEEE_754_Shims

    extension IEEE.`754`.RoundingControl {

        public enum Mode: Sendable, Equatable {

            case toNearest

            case downward

            case upward

            case towardZero

            internal init(cValue: IEEE754RoundingMode) {
                switch cValue {
                case IEEE754_ROUND_TONEAREST: self = .toNearest
                case IEEE754_ROUND_DOWNWARD: self = .downward
                case IEEE754_ROUND_UPWARD: self = .upward
                case IEEE754_ROUND_TOWARDZERO: self = .towardZero
                default: self = .toNearest
                }
            }
        }
    }

    extension IEEE.`754`.RoundingControl.Mode {
        internal var cValue: IEEE754RoundingMode {
            switch self {
            case .toNearest: return IEEE754_ROUND_TONEAREST
            case .downward: return IEEE754_ROUND_DOWNWARD
            case .upward: return IEEE754_ROUND_UPWARD
            case .towardZero: return IEEE754_ROUND_TOWARDZERO
            }
        }
    }
#endif
