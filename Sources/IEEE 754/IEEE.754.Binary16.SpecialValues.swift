#if !((os(macOS) || targetEnvironment(macCatalyst)) && arch(x86_64))
    extension IEEE.`754`.Binary16 {

        public enum SpecialValues {}
    }

    extension IEEE.`754`.Binary16.SpecialValues {

        public static let positiveZero: Float16 = 0.0

        public static let negativeZero: Float16 = -0.0

        public static let positiveInfinity: Float16 = Float16.infinity

        public static let negativeInfinity: Float16 = -Float16.infinity

        public static let quietNaN: Float16 = Float16.nan

        public static let signalingNaN: Float16 = Float16.signalingNaN
    }
#endif
