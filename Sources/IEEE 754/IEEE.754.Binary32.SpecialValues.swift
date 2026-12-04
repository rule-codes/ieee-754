extension IEEE.`754`.Binary32 {

    public enum SpecialValues {}
}

extension IEEE.`754`.Binary32.SpecialValues {

    public static let positiveZero: Float = 0.0

    public static let negativeZero: Float = -0.0

    public static let positiveInfinity: Float = Float.infinity

    public static let negativeInfinity: Float = -Float.infinity

    public static let quietNaN: Float = Float.nan

    public static let signalingNaN: Float = Float.signalingNaN
}
