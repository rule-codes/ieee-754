#if IEEE_754_SHIMS
    import IEEE_754_Shims

    extension IEEE.`754`.Comparison {

        @frozen
        public enum Signaling {}
    }

    extension IEEE.`754`.Comparison.Signaling {

        public static func equal(_ lhs: Double, _ rhs: Double) -> Bool {
            if lhs.isNaN || rhs.isNaN { IEEE.`754`.Exceptions.raise(.invalid) }
            return ieee754_signaling_equal(lhs, rhs) != 0
        }

        public static func less(_ lhs: Double, _ rhs: Double) -> Bool {
            if lhs.isNaN || rhs.isNaN { IEEE.`754`.Exceptions.raise(.invalid) }
            return ieee754_signaling_less(lhs, rhs) != 0
        }

        public static func lessEqual(_ lhs: Double, _ rhs: Double) -> Bool {
            if lhs.isNaN || rhs.isNaN { IEEE.`754`.Exceptions.raise(.invalid) }
            return ieee754_signaling_less_equal(lhs, rhs) != 0
        }

        public static func greater(_ lhs: Double, _ rhs: Double) -> Bool {
            if lhs.isNaN || rhs.isNaN { IEEE.`754`.Exceptions.raise(.invalid) }
            return ieee754_signaling_greater(lhs, rhs) != 0
        }

        public static func greaterEqual(_ lhs: Double, _ rhs: Double) -> Bool {
            if lhs.isNaN || rhs.isNaN { IEEE.`754`.Exceptions.raise(.invalid) }
            return ieee754_signaling_greater_equal(lhs, rhs) != 0
        }

        public static func notEqual(_ lhs: Double, _ rhs: Double) -> Bool {
            if lhs.isNaN || rhs.isNaN { IEEE.`754`.Exceptions.raise(.invalid) }
            return ieee754_signaling_not_equal(lhs, rhs) != 0
        }

        public static func equal(_ lhs: Float, _ rhs: Float) -> Bool {
            if lhs.isNaN || rhs.isNaN { IEEE.`754`.Exceptions.raise(.invalid) }
            return ieee754_signaling_equal_f(lhs, rhs) != 0
        }

        public static func less(_ lhs: Float, _ rhs: Float) -> Bool {
            if lhs.isNaN || rhs.isNaN { IEEE.`754`.Exceptions.raise(.invalid) }
            return ieee754_signaling_less_f(lhs, rhs) != 0
        }

        public static func lessEqual(_ lhs: Float, _ rhs: Float) -> Bool {
            if lhs.isNaN || rhs.isNaN { IEEE.`754`.Exceptions.raise(.invalid) }
            return ieee754_signaling_less_equal_f(lhs, rhs) != 0
        }

        public static func greater(_ lhs: Float, _ rhs: Float) -> Bool {
            if lhs.isNaN || rhs.isNaN { IEEE.`754`.Exceptions.raise(.invalid) }
            return ieee754_signaling_greater_f(lhs, rhs) != 0
        }

        public static func greaterEqual(_ lhs: Float, _ rhs: Float) -> Bool {
            if lhs.isNaN || rhs.isNaN { IEEE.`754`.Exceptions.raise(.invalid) }
            return ieee754_signaling_greater_equal_f(lhs, rhs) != 0
        }

        public static func notEqual(_ lhs: Float, _ rhs: Float) -> Bool {
            if lhs.isNaN || rhs.isNaN { IEEE.`754`.Exceptions.raise(.invalid) }
            return ieee754_signaling_not_equal_f(lhs, rhs) != 0
        }
    }
#endif
