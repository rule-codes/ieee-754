extension IEEE.`754`.Binary64 {

    public enum SpecialValues {}
}

extension IEEE.`754`.Binary64.SpecialValues {

    public static let positiveZero: Double = 0.0

    public static let negativeZero: Double = -0.0

    public static let positiveInfinity: Double = Double.infinity

    public static let negativeInfinity: Double = -Double.infinity

    public static let quietNaN: Double = Double.nan

    public static let signalingNaN: Double = Double.signalingNaN
}
