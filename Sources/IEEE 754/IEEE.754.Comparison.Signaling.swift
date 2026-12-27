#if IEEE_754_SHIMS
    import IEEE_754_Shims

    extension IEEE.`754`.Comparison {

        public enum Signaling {}
    }

    extension IEEE.`754`.Comparison.Signaling {

        public static func equal(_ lhs: Double, _ rhs: Double) -> Bool {
            if lhs.isNaN || rhs.isNaN { raiseInvalid() }
            return lhs == rhs
        }

        public static func less(_ lhs: Double, _ rhs: Double) -> Bool {
            if lhs.isNaN || rhs.isNaN { raiseInvalid() }
            return lhs < rhs
        }

        public static func lessEqual(_ lhs: Double, _ rhs: Double) -> Bool {
            if lhs.isNaN || rhs.isNaN { raiseInvalid() }
            return lhs <= rhs
        }

        public static func greater(_ lhs: Double, _ rhs: Double) -> Bool {
            if lhs.isNaN || rhs.isNaN { raiseInvalid() }
            return lhs > rhs
        }

        public static func greaterEqual(_ lhs: Double, _ rhs: Double) -> Bool {
            if lhs.isNaN || rhs.isNaN { raiseInvalid() }
            return lhs >= rhs
        }

        public static func notEqual(_ lhs: Double, _ rhs: Double) -> Bool {
            if lhs.isNaN || rhs.isNaN { raiseInvalid() }
            return lhs != rhs
        }

        public static func equal(_ lhs: Float, _ rhs: Float) -> Bool {
            if lhs.isNaN || rhs.isNaN { raiseInvalid() }
            return lhs == rhs
        }

        public static func less(_ lhs: Float, _ rhs: Float) -> Bool {
            if lhs.isNaN || rhs.isNaN { raiseInvalid() }
            return lhs < rhs
        }

        public static func lessEqual(_ lhs: Float, _ rhs: Float) -> Bool {
            if lhs.isNaN || rhs.isNaN { raiseInvalid() }
            return lhs <= rhs
        }

        public static func greater(_ lhs: Float, _ rhs: Float) -> Bool {
            if lhs.isNaN || rhs.isNaN { raiseInvalid() }
            return lhs > rhs
        }

        public static func greaterEqual(_ lhs: Float, _ rhs: Float) -> Bool {
            if lhs.isNaN || rhs.isNaN { raiseInvalid() }
            return lhs >= rhs
        }

        public static func notEqual(_ lhs: Float, _ rhs: Float) -> Bool {
            if lhs.isNaN || rhs.isNaN { raiseInvalid() }
            return lhs != rhs
        }

        static func raiseInvalid() {
            IEEE.`754`.Exceptions.raise(.invalid)
            ieee754_raise_fpu_invalid()
        }
    }
#endif
