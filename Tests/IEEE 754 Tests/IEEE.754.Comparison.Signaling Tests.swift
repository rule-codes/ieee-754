#if IEEE_754_SHIMS
    import IEEE_754
    import Testing

    @Suite
    struct `IEEE.754.Comparison.Signaling Tests` {
        typealias Signaling = IEEE.`754`.Comparison.Signaling

        struct Relation: Sendable, CustomTestStringConvertible {
            let testDescription: String
            let less: Bool
            let equal: Bool
            let greater: Bool
            let unordered: Bool
            let double: @Sendable (Double, Double) -> Bool
            let float: @Sendable (Float, Float) -> Bool
        }

        static let relations: [Relation] = [
            .init(testDescription: "equal", less: false, equal: true, greater: false, unordered: false, double: { Signaling.equal($0, $1) }, float: { Signaling.equal($0, $1) }),
            .init(testDescription: "not equal", less: true, equal: false, greater: true, unordered: true, double: { Signaling.notEqual($0, $1) }, float: { Signaling.notEqual($0, $1) }),
            .init(testDescription: "less", less: true, equal: false, greater: false, unordered: false, double: { Signaling.less($0, $1) }, float: { Signaling.less($0, $1) }),
            .init(testDescription: "less or equal", less: true, equal: true, greater: false, unordered: false, double: { Signaling.lessEqual($0, $1) }, float: { Signaling.lessEqual($0, $1) }),
            .init(testDescription: "greater", less: false, equal: false, greater: true, unordered: false, double: { Signaling.greater($0, $1) }, float: { Signaling.greater($0, $1) }),
            .init(
                testDescription: "greater or equal",
                less: false,
                equal: true,
                greater: true,
                unordered: false,
                double: { Signaling.greaterEqual($0, $1) },
                float: { Signaling.greaterEqual($0, $1) }
            ),
        ]

        func raising(_ compare: () -> Bool) -> (holds: Bool, flags: [IEEE.`754`.Exceptions.Flag]) {
            IEEE.`754`.Exceptions.clear()
            let holds = compare()
            return (holds, IEEE.`754`.Exceptions.raised.flags)
        }

        @Test(.ownExceptions)
        func `ordered numbers compare without a flag, and a NaN on either side raises invalid`() {
            IEEE.`754`.Exceptions.withClearFlags {
                for relation in Self.relations {
                    let cases: [(Double, Double, Bool)] = [
                        (1, 2, relation.less), (2, 2, relation.equal), (-0.0, 0.0, relation.equal), (2, 1, relation.greater),
                        (-.infinity, .infinity, relation.less),
                    ]
                    for (left, right, holds) in cases {
                        let double = raising { relation.double(left, right) }
                        let float = raising { relation.float(Float(left), Float(right)) }
                        #expect(double.holds == holds && double.flags.isEmpty, "\(left) \(relation.testDescription) \(right)")
                        #expect(float.holds == holds && float.flags.isEmpty, "\(left) \(relation.testDescription) \(right)")
                    }
                    for (left, right) in [(Double.nan, 1), (1, .nan), (.nan, .nan)] {
                        let double = raising { relation.double(left, right) }
                        let float = raising { relation.float(Float(left), Float(right)) }
                        #expect(double.holds == relation.unordered && double.flags == [.invalid], "\(left) \(relation.testDescription) \(right)")
                        #expect(float.holds == relation.unordered && float.flags == [.invalid], "\(left) \(relation.testDescription) \(right)")
                    }
                }
            }
        }

        @Test(.ownExceptions)
        func `a NaN raises invalid in the floating point unit too, and ordered numbers do not`() {
            for relation in Self.relations {
                Float.exception.clear()
                _ = relation.double(1, 2)
                _ = relation.float(1, 2)
                #expect(!Float.exception.test().invalid, "\(relation.testDescription)")

                _ = relation.double(.nan, 1)
                #expect(Float.exception.test().invalid, "\(relation.testDescription)")

                Float.exception.clear()
                _ = relation.float(1, .nan)
                #expect(Float.exception.test().invalid, "\(relation.testDescription)")
            }
            Float.exception.clear()
        }
    }
#endif
