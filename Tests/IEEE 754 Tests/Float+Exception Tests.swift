#if IEEE_754_SHIMS
    import IEEE_754
    import Testing

    @Suite
    struct `Float+Exception Tests` {
        struct Operation: Sendable, CustomTestStringConvertible {
            let testDescription: String
            let raises: Float.Exception.State
            let left: Double
            let right: Double
            let result: @Sendable (Double, Double) -> Double
        }

        static func state(
            invalid: Bool = false,
            division: Bool = false,
            overflow: Bool = false,
            underflow: Bool = false,
            inexact: Bool = false
        ) -> Float.Exception.State {
            .init(invalid: invalid, division: division, overflow: overflow, underflow: underflow, inexact: inexact)
        }

        static let operations: [Operation] = [
            .init(testDescription: "1 / 2", raises: state(), left: 1, right: 2, result: { $0 / $1 }),
            .init(testDescription: "0 / 0", raises: state(invalid: true), left: 0, right: 0, result: { $0 / $1 }),
            .init(testDescription: "1 / 0", raises: state(division: true), left: 1, right: 0, result: { $0 / $1 }),
            .init(testDescription: "1 / 3", raises: state(inexact: true), left: 1, right: 3, result: { $0 / $1 }),
            .init(
                testDescription: "the largest number times 2",
                raises: state(overflow: true, inexact: true),
                left: .greatestFiniteMagnitude,
                right: 2,
                result: { $0 * $1 }
            ),
            .init(
                testDescription: "the least normal number / 3",
                raises: state(underflow: true, inexact: true),
                left: .leastNormalMagnitude,
                right: 3,
                result: { $0 / $1 }
            ),
        ]

        @Test(arguments: operations)
        func `an operation raises exactly its own flags, and clear lowers them`(operation: Operation) {
            Float.exception.clear()
            let result = operation.result(operation.left, operation.right)
            let raised = Float.exception.test()
            Float.exception.clear()
            let cleared = Float.exception.test()

            #expect(raised == operation.raises, "\(result)")
            #expect(cleared == Self.state())
        }
    }
#endif
