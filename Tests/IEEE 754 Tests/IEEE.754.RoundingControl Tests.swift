#if IEEE_754_SHIMS
    import IEEE_754
    import Testing

    @Suite
    struct `IEEE.754.RoundingControl Tests` {
        typealias RoundingControl = IEEE.`754`.RoundingControl

        struct Stop: Swift::Error {}

        static let modes: [RoundingControl.Mode] = [.toNearest, .downward, .upward, .towardZero]

        @Test
        func `a mode that is set is the mode in force`() {
            let original = RoundingControl.get()
            defer { RoundingControl.set(original) }
            for mode in Self.modes {
                RoundingControl.set(mode)
                #expect(RoundingControl.get() == mode)
            }
        }

        @Test
        func `a scope has its own mode and gives the mode around it back`() {
            for outer in Self.modes {
                RoundingControl.withMode(outer) {
                    for inner in Self.modes {
                        let seen = RoundingControl.withMode(inner) { RoundingControl.get() }
                        #expect(seen == inner)
                        #expect(RoundingControl.get() == outer)
                    }
                }
            }
        }

        @Test
        func `a scope that throws gives the mode around it back`() {
            RoundingControl.withMode(.downward) {
                #expect(throws: Stop.self) {
                    try RoundingControl.withMode(.upward) { () throws(Stop) in throw Stop() }
                }
                #expect(RoundingControl.get() == .downward)
            }
        }
    }
#endif
