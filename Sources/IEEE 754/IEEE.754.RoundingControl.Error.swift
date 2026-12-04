#if IEEE_754_SHIMS
    import IEEE_754_Shims

    extension IEEE.`754`.RoundingControl {

        public enum Error: Swift::Error {

            case setFailed
        }
    }
#endif
