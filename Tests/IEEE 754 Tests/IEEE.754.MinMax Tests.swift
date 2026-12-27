import Testing

@testable import IEEE_754

enum `IEEE.754.MinMax Tests` {}

extension `IEEE.754.MinMax Tests` {
    @Suite
    struct Test {
        @Test(arguments: [(3.14, 2.71, 2.71), (2.71, 3.14, 2.71), (3.14, 3.14, 3.14)])
        func `normal Values`(x: Double, y: Double, expected: Double) {
            #expect(IEEE.`754`.MinMax.minimum(x, y) == expected)
        }

        @Test func `signed Zeros`() {
            let result = IEEE.`754`.MinMax.minimum(-0.0, 0.0)
            #expect(result.isZero, "minimum should be zero")
            #expect(result.sign == .minus, "minimum(-0.0, +0.0) should be -0.0")

            let result2 = IEEE.`754`.MinMax.minimum(0.0, -0.0)
            #expect(result2.sign == .minus, "minimum(+0.0, -0.0) should be -0.0")
        }

        @Test func `nan Propagation`() {
            #expect(IEEE.`754`.MinMax.minimum(Double.nan, 3.14).isNaN, "minimum propagates NaN")
            #expect(IEEE.`754`.MinMax.minimum(3.14, Double.nan).isNaN, "minimum propagates NaN")
            #expect(IEEE.`754`.MinMax.minimum(Double.nan, Double.nan).isNaN, "minimum propagates NaN")
        }

        @Test func infinities() {
            #expect(IEEE.`754`.MinMax.minimum(-Double.infinity, 0.0) == -Double.infinity)
            #expect(IEEE.`754`.MinMax.minimum(0.0, Double.infinity) == 0.0)
            #expect(IEEE.`754`.MinMax.minimum(Double.infinity, Double.infinity) == Double.infinity)
        }
    }
}

extension `IEEE.754.MinMax Tests`.Test {
    @Suite
    struct DoubleMaximum {
        @Test(arguments: [(3.14, 2.71, 3.14), (2.71, 3.14, 3.14), (3.14, 3.14, 3.14)])
        func `normal Values`(x: Double, y: Double, expected: Double) {
            #expect(IEEE.`754`.MinMax.maximum(x, y) == expected)
        }

        @Test func `signed Zeros`() {
            let result = IEEE.`754`.MinMax.maximum(-0.0, 0.0)
            #expect(result.isZero, "maximum should be zero")
            #expect(result.sign == .plus, "maximum(-0.0, +0.0) should be +0.0")

            let result2 = IEEE.`754`.MinMax.maximum(0.0, -0.0)
            #expect(result2.sign == .plus, "maximum(+0.0, -0.0) should be +0.0")
        }

        @Test func `nan Propagation`() {
            #expect(IEEE.`754`.MinMax.maximum(Double.nan, 3.14).isNaN, "maximum propagates NaN")
            #expect(IEEE.`754`.MinMax.maximum(3.14, Double.nan).isNaN, "maximum propagates NaN")
        }
    }
}

extension `IEEE.754.MinMax Tests`.Test {
    @Suite
    struct DoubleMinimumNumber {
        @Test(arguments: [(3.14, 2.71, 2.71), (2.71, 3.14, 2.71)])
        func `normal Values`(x: Double, y: Double, expected: Double) {
            #expect(IEEE.`754`.MinMax.minimumNumber(x, y) == expected)
        }

        @Test func `nan Preference`() {
            #expect(
                IEEE.`754`.MinMax.minimumNumber(Double.nan, 3.14) == 3.14,
                "Prefer number over NaN"
            )
            #expect(
                IEEE.`754`.MinMax.minimumNumber(3.14, Double.nan) == 3.14,
                "Prefer number over NaN"
            )
            #expect(
                IEEE.`754`.MinMax.minimumNumber(Double.nan, Double.nan).isNaN,
                "Both NaN returns NaN"
            )
        }

        @Test func `signed Zeros`() {
            let result = IEEE.`754`.MinMax.minimumNumber(-0.0, 0.0)
            #expect(result.sign == .minus, "minimumNumber(-0.0, +0.0) should be -0.0")
        }
    }
}

extension `IEEE.754.MinMax Tests`.Test {
    @Suite
    struct DoubleMaximumNumber {
        @Test(arguments: [(3.14, 2.71, 3.14), (2.71, 3.14, 3.14)])
        func `normal Values`(x: Double, y: Double, expected: Double) {
            #expect(IEEE.`754`.MinMax.maximumNumber(x, y) == expected)
        }

        @Test func `nan Preference`() {
            #expect(
                IEEE.`754`.MinMax.maximumNumber(Double.nan, 3.14) == 3.14,
                "Prefer number over NaN"
            )
            #expect(
                IEEE.`754`.MinMax.maximumNumber(3.14, Double.nan) == 3.14,
                "Prefer number over NaN"
            )
            #expect(
                IEEE.`754`.MinMax.maximumNumber(Double.nan, Double.nan).isNaN,
                "Both NaN returns NaN"
            )
        }
    }
}

extension `IEEE.754.MinMax Tests`.Test {
    @Suite
    struct DoubleMinimumMagnitude {
        @Test func `by Absolute Value`() {
            #expect(IEEE.`754`.MinMax.minimumMagnitude(3.14, -2.71) == -2.71, "Select by magnitude")
            #expect(IEEE.`754`.MinMax.minimumMagnitude(-3.14, 2.71) == 2.71, "Select by magnitude")
            #expect(
                IEEE.`754`.MinMax.minimumMagnitude(-3.14, 3.14) == -3.14,
                "Equal magnitude: tie-break by sign"
            )
        }

        @Test func `nan Propagation`() {
            #expect(IEEE.`754`.MinMax.minimumMagnitude(Double.nan, 3.14).isNaN, "Propagate NaN")
            #expect(IEEE.`754`.MinMax.minimumMagnitude(3.14, Double.nan).isNaN, "Propagate NaN")
        }

        @Test func `zero Handling`() {
            #expect(
                IEEE.`754`.MinMax.minimumMagnitude(0.0, 3.14) == 0.0,
                "Zero has smallest magnitude"
            )
            #expect(
                IEEE.`754`.MinMax.minimumMagnitude(-0.0, 3.14) == -0.0,
                "Zero has smallest magnitude"
            )
        }
    }
}

extension `IEEE.754.MinMax Tests`.Test {
    @Suite
    struct DoubleMaximumMagnitude {
        @Test func `by Absolute Value`() {
            #expect(IEEE.`754`.MinMax.maximumMagnitude(3.14, -2.71) == 3.14, "Select by magnitude")
            #expect(IEEE.`754`.MinMax.maximumMagnitude(-3.14, 2.71) == -3.14, "Select by magnitude")
        }

        @Test func `nan Propagation`() {
            #expect(IEEE.`754`.MinMax.maximumMagnitude(Double.nan, 3.14).isNaN, "Propagate NaN")
            #expect(IEEE.`754`.MinMax.maximumMagnitude(3.14, Double.nan).isNaN, "Propagate NaN")
        }

        @Test func infinities() {
            #expect(
                IEEE.`754`.MinMax.maximumMagnitude(Double.infinity, 100.0) == Double.infinity,
                "Infinity has largest magnitude"
            )
            #expect(
                IEEE.`754`.MinMax.maximumMagnitude(-Double.infinity, 100.0) == -Double.infinity,
                "Negative infinity has largest magnitude"
            )
        }
    }
}

extension `IEEE.754.MinMax Tests`.Test {
    @Suite
    struct DoubleMinimumMagnitudeNumber {
        @Test func `by Absolute Value`() {
            #expect(
                IEEE.`754`.MinMax.minimumMagnitudeNumber(3.14, -2.71) == -2.71,
                "Select by magnitude"
            )
            #expect(
                IEEE.`754`.MinMax.minimumMagnitudeNumber(-3.14, 2.71) == 2.71,
                "Select by magnitude"
            )
        }

        @Test func `nan Preference`() {
            #expect(
                IEEE.`754`.MinMax.minimumMagnitudeNumber(Double.nan, 3.14) == 3.14,
                "Prefer number over NaN"
            )
            #expect(
                IEEE.`754`.MinMax.minimumMagnitudeNumber(3.14, Double.nan) == 3.14,
                "Prefer number over NaN"
            )
        }
    }
}

extension `IEEE.754.MinMax Tests`.Test {
    @Suite
    struct DoubleMaximumMagnitudeNumber {
        @Test func `by Absolute Value`() {
            #expect(
                IEEE.`754`.MinMax.maximumMagnitudeNumber(3.14, -2.71) == 3.14,
                "Select by magnitude"
            )
            #expect(
                IEEE.`754`.MinMax.maximumMagnitudeNumber(-3.14, 2.71) == -3.14,
                "Select by magnitude"
            )
        }

        @Test func `nan Preference`() {
            #expect(
                IEEE.`754`.MinMax.maximumMagnitudeNumber(Double.nan, 3.14) == 3.14,
                "Prefer number over NaN"
            )
            #expect(
                IEEE.`754`.MinMax.maximumMagnitudeNumber(3.14, Double.nan) == 3.14,
                "Prefer number over NaN"
            )
        }
    }
}

extension `IEEE.754.MinMax Tests`.Test {
    @Suite
    struct FloatMinimum {
        @Test(arguments: [
            (Float(3.14), Float(2.71), Float(2.71)), (Float(2.71), Float(3.14), Float(2.71)),
        ])
        func `normal Values`(x: Float, y: Float, expected: Float) {
            #expect(IEEE.`754`.MinMax.minimum(x, y) == expected)
        }

        @Test func `signed Zeros`() {
            let result = IEEE.`754`.MinMax.minimum(Float(-0.0), Float(0.0))
            #expect(result.sign == .minus, "minimum(-0.0, +0.0) should be -0.0")
        }

        @Test func `nan Propagation`() {
            #expect(IEEE.`754`.MinMax.minimum(Float.nan, Float(3.14)).isNaN, "minimum propagates NaN")
        }
    }
}

extension `IEEE.754.MinMax Tests`.Test {
    @Suite
    struct FloatMaximum {
        @Test(arguments: [
            (Float(3.14), Float(2.71), Float(3.14)), (Float(2.71), Float(3.14), Float(3.14)),
        ])
        func `normal Values`(x: Float, y: Float, expected: Float) {
            #expect(IEEE.`754`.MinMax.maximum(x, y) == expected)
        }

        @Test func `signed Zeros`() {
            let result = IEEE.`754`.MinMax.maximum(Float(-0.0), Float(0.0))
            #expect(result.sign == .plus, "maximum(-0.0, +0.0) should be +0.0")
        }
    }
}

extension `IEEE.754.MinMax Tests`.Test {
    @Suite
    struct FloatMinimumNumber {
        @Test func `nan Preference`() {
            #expect(
                IEEE.`754`.MinMax.minimumNumber(Float.nan, Float(3.14)) == Float(3.14),
                "Prefer number over NaN"
            )
            #expect(
                IEEE.`754`.MinMax.minimumNumber(Float(3.14), Float.nan) == Float(3.14),
                "Prefer number over NaN"
            )
        }
    }
}

extension `IEEE.754.MinMax Tests`.Test {
    @Suite
    struct FloatMaximumNumber {
        @Test func `nan Preference`() {
            #expect(
                IEEE.`754`.MinMax.maximumNumber(Float.nan, Float(3.14)) == Float(3.14),
                "Prefer number over NaN"
            )
            #expect(
                IEEE.`754`.MinMax.maximumNumber(Float(3.14), Float.nan) == Float(3.14),
                "Prefer number over NaN"
            )
        }
    }
}

extension `IEEE.754.MinMax Tests`.Test {
    @Suite
    struct FloatMinimumMagnitude {
        @Test func `by Absolute Value`() {
            #expect(
                IEEE.`754`.MinMax.minimumMagnitude(Float(3.14), Float(-2.71)) == Float(-2.71),
                "Select by magnitude"
            )
            #expect(
                IEEE.`754`.MinMax.minimumMagnitude(Float(-3.14), Float(2.71)) == Float(2.71),
                "Select by magnitude"
            )
        }
    }
}

extension `IEEE.754.MinMax Tests`.Test {
    @Suite
    struct FloatMaximumMagnitude {
        @Test func `by Absolute Value`() {
            #expect(
                IEEE.`754`.MinMax.maximumMagnitude(Float(3.14), Float(-2.71)) == Float(3.14),
                "Select by magnitude"
            )
            #expect(
                IEEE.`754`.MinMax.maximumMagnitude(Float(-3.14), Float(2.71)) == Float(-3.14),
                "Select by magnitude"
            )
        }
    }
}

extension `IEEE.754.MinMax Tests`.Test {
    @Suite
    struct MinMaxOperation {
        @Test
        func `apply with Operation enum - standard(.minimum)`() {
            #expect(IEEE.`754`.MinMax.apply(3.14, 2.71, operation: .standard(.minimum)) == 2.71)
            #expect(IEEE.`754`.MinMax.apply(Double.nan, 3.14, operation: .standard(.minimum)).isNaN)
        }

        @Test
        func `apply with Operation enum - standard(.maximum)`() {
            #expect(IEEE.`754`.MinMax.apply(3.14, 2.71, operation: .standard(.maximum)) == 3.14)
            #expect(IEEE.`754`.MinMax.apply(Double.nan, 3.14, operation: .standard(.maximum)).isNaN)
        }

        @Test
        func `apply with Operation enum - number(.minimum)`() {
            #expect(IEEE.`754`.MinMax.apply(3.14, 2.71, operation: .number(.minimum)) == 2.71)
            #expect(IEEE.`754`.MinMax.apply(Double.nan, 3.14, operation: .number(.minimum)) == 3.14)
        }

        @Test
        func `apply with Operation enum - number(.maximum)`() {
            #expect(IEEE.`754`.MinMax.apply(3.14, 2.71, operation: .number(.maximum)) == 3.14)
            #expect(IEEE.`754`.MinMax.apply(Double.nan, 3.14, operation: .number(.maximum)) == 3.14)
        }

        @Test
        func `apply with Operation enum - magnitude(.minimum, preferNumber: false)`() {
            #expect(
                IEEE.`754`.MinMax.apply(
                    3.14,
                    -2.71,
                    operation: .magnitude(.minimum, preferNumber: false)
                ) == -2.71
            )
            #expect(
                IEEE.`754`.MinMax.apply(
                    Double.nan,
                    3.14,
                    operation: .magnitude(.minimum, preferNumber: false)
                ).isNaN
            )
        }

        @Test
        func `apply with Operation enum - magnitude(.maximum, preferNumber: false)`() {
            #expect(
                IEEE.`754`.MinMax.apply(
                    3.14,
                    -2.71,
                    operation: .magnitude(.maximum, preferNumber: false)
                ) == 3.14
            )
        }

        @Test
        func `apply with Operation enum - magnitude(.minimum, preferNumber: true)`() {
            #expect(
                IEEE.`754`.MinMax.apply(
                    3.14,
                    -2.71,
                    operation: .magnitude(.minimum, preferNumber: true)
                ) == -2.71
            )
            #expect(
                IEEE.`754`.MinMax.apply(
                    Double.nan,
                    3.14,
                    operation: .magnitude(.minimum, preferNumber: true)
                ) == 3.14
            )
        }

        @Test
        func `apply with Operation enum - magnitude(.maximum, preferNumber: true)`() {
            #expect(
                IEEE.`754`.MinMax.apply(
                    3.14,
                    -2.71,
                    operation: .magnitude(.maximum, preferNumber: true)
                ) == 3.14
            )
            #expect(
                IEEE.`754`.MinMax.apply(
                    Double.nan,
                    3.14,
                    operation: .magnitude(.maximum, preferNumber: true)
                ) == 3.14
            )
        }

        @Test
        func `Operation enum pattern matching works correctly`() {
            let operations: [IEEE.`754`.MinMax.Operation] = [
                .standard(.minimum),
                .standard(.maximum),
                .number(.minimum),
                .number(.maximum),
                .magnitude(.minimum, preferNumber: false),
                .magnitude(.maximum, preferNumber: false),
                .magnitude(.minimum, preferNumber: true),
                .magnitude(.maximum, preferNumber: true),
            ]

            for operation in operations {
                let result = IEEE.`754`.MinMax.apply(3.14, 2.71, operation: operation)
                #expect(result.isFinite)

                switch operation {
                case .standard(.minimum), .number(.minimum), .magnitude(.minimum, _):
                    #expect(result <= 3.14)

                case .standard(.maximum), .number(.maximum), .magnitude(.maximum, _):
                    #expect(result >= 2.71)
                }
            }
        }
    }
}

extension `IEEE.754.MinMax Tests`.Test {
    @Suite
    struct Laws {
        typealias MinMax = IEEE.`754`.MinMax

        static let modes: [MinMax.Operation.Mode] = [.minimum, .maximum]

        static func operations(_ mode: MinMax.Operation.Mode) -> [MinMax.Operation] {
            [.standard(mode), .number(mode), .magnitude(mode, preferNumber: false), .magnitude(mode, preferNumber: true)]
        }

        static func prefersNumber(_ operation: MinMax.Operation) -> Bool {
            switch operation {
            case .standard, .magnitude(_, preferNumber: false): false
            case .number, .magnitude(_, preferNumber: true): true
            }
        }

        @Test func `the minimum of two zeros is negative and the maximum positive, in either order`() {
            for mode in Self.modes {
                for operation in Self.operations(mode) {
                    let sign: FloatingPointSign = mode == .minimum ? .minus : .plus
                    #expect(MinMax.apply(0.0 as Double, -0.0, operation: operation).sign == sign, "\(operation)")
                    #expect(MinMax.apply(-0.0 as Double, 0.0, operation: operation).sign == sign, "\(operation)")
                    #expect(MinMax.apply(0.0 as Float, -0.0, operation: operation).sign == sign, "\(operation)")
                    #expect(MinMax.apply(-0.0 as Float, 0.0, operation: operation).sign == sign, "\(operation)")
                }
            }
        }

        @Test func `one NaN gives way to a number only where numbers are preferred, and two give a NaN`() {
            for operation in Self.modes.flatMap(Self.operations) {
                let prefersNumber = Self.prefersNumber(operation)
                for result in [MinMax.apply(.nan, 2 as Double, operation: operation), MinMax.apply(2 as Double, .nan, operation: operation)] {
                    #expect(prefersNumber ? result == 2 : result.isNaN, "\(operation)")
                }
                for result in [MinMax.apply(.nan, 2 as Float, operation: operation), MinMax.apply(2 as Float, .nan, operation: operation)] {
                    #expect(prefersNumber ? result == 2 : result.isNaN, "\(operation)")
                }
                #expect(MinMax.apply(Double.nan, .nan, operation: operation).isNaN, "\(operation)")
                #expect(MinMax.apply(Float.nan, .nan, operation: operation).isNaN, "\(operation)")
            }
        }

        @Test func `a magnitude is compared without the sign and returned with it`() {
            for preferNumber in [false, true] {
                #expect(MinMax.apply(-3 as Float, 2, operation: .magnitude(.minimum, preferNumber: preferNumber)) == 2)
                #expect(MinMax.apply(-3 as Float, 2, operation: .magnitude(.maximum, preferNumber: preferNumber)) == -3)
                #expect(MinMax.apply(-2 as Float, 2, operation: .magnitude(.minimum, preferNumber: preferNumber)) == -2)
            }
        }
    }
}

extension `IEEE.754.MinMax Tests`.Test {
    @Suite
    struct Order {
        typealias MinMax = IEEE.`754`.MinMax

        static let byValue: [Double] = [-.infinity, -2, -1, -0.0, 0.0, 1, 2, .infinity]
        static let byMagnitude: [Double] = [-0.0, 0.0, -1, 1, -2, 2, -.infinity, .infinity]

        @Test
        func `of two Double numbers the minimum stands lower in their order and the maximum higher`() {
            let orders: [([Double], (MinMax.Operation.Mode) -> [MinMax.Operation])] = [
                (Self.byValue.map { Double($0) }, { [.standard($0), .number($0)] }),
                (Self.byMagnitude.map { Double($0) }, { [.magnitude($0, preferNumber: false), .magnitude($0, preferNumber: true)] }),
            ]
            for (order, operations) in orders {
                for (i, x) in order.enumerated() {
                    for (j, y) in order.enumerated() {
                        for operation in operations(.minimum) {
                            let result = MinMax.apply(x, y, operation: operation)
                            #expect(result.bitPattern == order[min(i, j)].bitPattern, "\(operation) of \(x) and \(y)")
                        }
                        for operation in operations(.maximum) {
                            let result = MinMax.apply(x, y, operation: operation)
                            #expect(result.bitPattern == order[max(i, j)].bitPattern, "\(operation) of \(x) and \(y)")
                        }
                    }
                }
            }
        }

        @Test
        func `a Double NaN is the result, or gives way to the number where a number is preferred`() {
            let nan = Double.nan
            for mode: MinMax.Operation.Mode in [.minimum, .maximum] {
                for operation: MinMax.Operation in [.standard(mode), .magnitude(mode, preferNumber: false)] {
                    #expect(MinMax.apply(nan, 1, operation: operation).isNaN)
                    #expect(MinMax.apply(1, nan, operation: operation).isNaN)
                    #expect(MinMax.apply(nan, nan, operation: operation).isNaN)
                }
                for operation: MinMax.Operation in [.number(mode), .magnitude(mode, preferNumber: true)] {
                    #expect(MinMax.apply(nan, 1, operation: operation) == 1)
                    #expect(MinMax.apply(1, nan, operation: operation) == 1)
                    #expect(MinMax.apply(nan, nan, operation: operation).isNaN)
                }
            }
        }

        @Test
        func `of two Float numbers the minimum stands lower in their order and the maximum higher`() {
            let orders: [([Float], (MinMax.Operation.Mode) -> [MinMax.Operation])] = [
                (Self.byValue.map { Float($0) }, { [.standard($0), .number($0)] }),
                (Self.byMagnitude.map { Float($0) }, { [.magnitude($0, preferNumber: false), .magnitude($0, preferNumber: true)] }),
            ]
            for (order, operations) in orders {
                for (i, x) in order.enumerated() {
                    for (j, y) in order.enumerated() {
                        for operation in operations(.minimum) {
                            let result = MinMax.apply(x, y, operation: operation)
                            #expect(result.bitPattern == order[min(i, j)].bitPattern, "\(operation) of \(x) and \(y)")
                        }
                        for operation in operations(.maximum) {
                            let result = MinMax.apply(x, y, operation: operation)
                            #expect(result.bitPattern == order[max(i, j)].bitPattern, "\(operation) of \(x) and \(y)")
                        }
                    }
                }
            }
        }

        @Test
        func `a Float NaN is the result, or gives way to the number where a number is preferred`() {
            let nan = Float.nan
            for mode: MinMax.Operation.Mode in [.minimum, .maximum] {
                for operation: MinMax.Operation in [.standard(mode), .magnitude(mode, preferNumber: false)] {
                    #expect(MinMax.apply(nan, 1, operation: operation).isNaN)
                    #expect(MinMax.apply(1, nan, operation: operation).isNaN)
                    #expect(MinMax.apply(nan, nan, operation: operation).isNaN)
                }
                for operation: MinMax.Operation in [.number(mode), .magnitude(mode, preferNumber: true)] {
                    #expect(MinMax.apply(nan, 1, operation: operation) == 1)
                    #expect(MinMax.apply(1, nan, operation: operation) == 1)
                    #expect(MinMax.apply(nan, nan, operation: operation).isNaN)
                }
            }
        }
    }
}
