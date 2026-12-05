#if canImport(FloatingPointTypes) && compiler(>=5.9)
    extension IEEE.`754`.Binary16 {

        public enum SpecialValues {}
    }

    extension IEEE.`754`.Binary16.SpecialValues {

        @available(macOS 14.0, iOS 17.0, watchOS 10.0, tvOS 17.0, *)
        public static let positiveZero: Float16 = 0.0

        @available(macOS 14.0, iOS 17.0, watchOS 10.0, tvOS 17.0, *)
        public static let negativeZero: Float16 = -0.0

        @available(macOS 14.0, iOS 17.0, watchOS 10.0, tvOS 17.0, *)
        public static let positiveInfinity: Float16 = Float16.infinity

        @available(macOS 14.0, iOS 17.0, watchOS 10.0, tvOS 17.0, *)
        public static let negativeInfinity: Float16 = -Float16.infinity

        @available(macOS 14.0, iOS 17.0, watchOS 10.0, tvOS 17.0, *)
        public static let quietNaN: Float16 = Float16.nan

        @available(macOS 14.0, iOS 17.0, watchOS 10.0, tvOS 17.0, *)
        public static let signalingNaN: Float16 = Float16.signalingNaN
    }
#endif
