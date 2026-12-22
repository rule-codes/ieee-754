import IEEE_754
import Testing

@Suite
struct `IEEE.754.NextOperations.Direction.Target Tests` {
    typealias Target = IEEE.`754`.NextOperations.Direction.Target

    @Test
    func `targets are equal when they are the same bits`() {
        let targets: [Target] = [.positiveInfinity, .negativeInfinity, .value(0.0), .value(-0.0), .value(1), .value(.nan), .value(.infinity)]
        for (left, one) in targets.enumerated() {
            for (right, other) in targets.enumerated() {
                #expect((one == other) == (left == right), "\(one) and \(other)")
            }
        }
    }

    @Test
    func `a zero steps to the zero of the other sign, and a NaN target gives a NaN`() {
        #expect(IEEE.`754`.NextOperations.nextAfter(0.0 as Float, toward: -0.0).sign == .minus)
        #expect(IEEE.`754`.NextOperations.nextAfter(-0.0 as Float, toward: 0.0).sign == .plus)
        #expect(IEEE.`754`.NextOperations.nextAfter(0.0 as Float, toward: 0.0).bitPattern == 0)
        #expect(IEEE.`754`.NextOperations.nextAfter(1 as Float, toward: .nan).isNaN)
    }
}
