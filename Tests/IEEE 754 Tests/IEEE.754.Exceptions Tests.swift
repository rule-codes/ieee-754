import Testing

@testable import IEEE_754

enum `IEEE.754.Exceptions Tests` {}

extension `IEEE.754.Exceptions Tests` {
    @Suite(.serialized)
    struct Test {
        @Test(.ownExceptions) func `Raise And Test Invalid`() {
            IEEE.`754`.Exceptions.clear()
            IEEE.`754`.Exceptions.raise(.invalid)
            #expect(IEEE.`754`.Exceptions.test(.invalid))
            #expect(!IEEE.`754`.Exceptions.test(.overflow))
        }

        @Test(.ownExceptions) func `Raise And Test Division By Zero`() {
            IEEE.`754`.Exceptions.clear()
            IEEE.`754`.Exceptions.raise(.divisionByZero)
            #expect(IEEE.`754`.Exceptions.test(.divisionByZero))
            #expect(!IEEE.`754`.Exceptions.test(.invalid))
        }

        @Test(.ownExceptions) func `Raise And Test Overflow`() {
            IEEE.`754`.Exceptions.clear()
            IEEE.`754`.Exceptions.raise(.overflow)
            #expect(IEEE.`754`.Exceptions.test(.overflow))
            #expect(!IEEE.`754`.Exceptions.test(.underflow))
        }

        @Test(.ownExceptions) func `Raise And Test Underflow`() {
            IEEE.`754`.Exceptions.clear()
            IEEE.`754`.Exceptions.raise(.underflow)
            #expect(IEEE.`754`.Exceptions.test(.underflow))
            #expect(!IEEE.`754`.Exceptions.test(.overflow))
        }

        @Test(.ownExceptions) func `Raise And Test Inexact`() {
            IEEE.`754`.Exceptions.clear()
            IEEE.`754`.Exceptions.raise(.inexact)
            #expect(IEEE.`754`.Exceptions.test(.inexact))
            #expect(!IEEE.`754`.Exceptions.test(.invalid))
        }

        @Test(.ownExceptions) func `Clear Specific Flag`() {
            IEEE.`754`.Exceptions.clear()
            IEEE.`754`.Exceptions.raise(.invalid)
            IEEE.`754`.Exceptions.raise(.overflow)
            #expect(IEEE.`754`.Exceptions.test(.invalid))
            #expect(IEEE.`754`.Exceptions.test(.overflow))

            IEEE.`754`.Exceptions.clear(.invalid)
            #expect(!IEEE.`754`.Exceptions.test(.invalid))
            #expect(IEEE.`754`.Exceptions.test(.overflow))
        }

        @Test(.ownExceptions) func `Clear All Flags`() {
            IEEE.`754`.Exceptions.raise(.invalid)
            IEEE.`754`.Exceptions.raise(.divisionByZero)
            IEEE.`754`.Exceptions.raise(.overflow)
            IEEE.`754`.Exceptions.raise(.underflow)
            IEEE.`754`.Exceptions.raise(.inexact)

            IEEE.`754`.Exceptions.clear()

            #expect(!IEEE.`754`.Exceptions.test(.invalid))
            #expect(!IEEE.`754`.Exceptions.test(.divisionByZero))
            #expect(!IEEE.`754`.Exceptions.test(.overflow))
            #expect(!IEEE.`754`.Exceptions.test(.underflow))
            #expect(!IEEE.`754`.Exceptions.test(.inexact))
        }

        @Test(.ownExceptions) func `Multiple Flags`() {
            IEEE.`754`.Exceptions.clear()
            IEEE.`754`.Exceptions.raise(.invalid)
            IEEE.`754`.Exceptions.raise(.overflow)
            IEEE.`754`.Exceptions.raise(.inexact)

            #expect(IEEE.`754`.Exceptions.test(.invalid))
            #expect(IEEE.`754`.Exceptions.test(.overflow))
            #expect(IEEE.`754`.Exceptions.test(.inexact))
            #expect(!IEEE.`754`.Exceptions.test(.underflow))
            #expect(!IEEE.`754`.Exceptions.test(.divisionByZero))
        }

        @Test(.ownExceptions) func `Any Raised When No Flags`() {
            IEEE.`754`.Exceptions.clear()
            #expect(!IEEE.`754`.Exceptions.raised.any)
        }

        @Test(.ownExceptions) func `Any Raised When One Flag Set`() {
            IEEE.`754`.Exceptions.clear()
            IEEE.`754`.Exceptions.raise(.overflow)
            #expect(IEEE.`754`.Exceptions.raised.any)
        }

        @Test(.ownExceptions) func `Any Raised When Multiple Flags`() {
            IEEE.`754`.Exceptions.clear()
            IEEE.`754`.Exceptions.raise(.invalid)
            IEEE.`754`.Exceptions.raise(.inexact)
            #expect(IEEE.`754`.Exceptions.raised.any)
        }

        @Test(.ownExceptions) func `Get Raised Flags When None`() {
            IEEE.`754`.Exceptions.clear()
            let raised = IEEE.`754`.Exceptions.raised.flags
            #expect(raised.isEmpty)
        }

        @Test(.ownExceptions) func `Get Raised Flags When One`() {
            IEEE.`754`.Exceptions.clear()
            IEEE.`754`.Exceptions.raise(.overflow)
            let raised = IEEE.`754`.Exceptions.raised.flags
            #expect(raised.count == 1)
            #expect(raised.contains(.overflow))
        }

        @Test(.ownExceptions) func `Get Raised Flags When Multiple`() {
            IEEE.`754`.Exceptions.clear()
            IEEE.`754`.Exceptions.raise(.invalid)
            IEEE.`754`.Exceptions.raise(.overflow)
            IEEE.`754`.Exceptions.raise(.inexact)
            let raised = IEEE.`754`.Exceptions.raised.flags
            #expect(raised.count == 3)
            #expect(raised.contains(.invalid))
            #expect(raised.contains(.overflow))
            #expect(raised.contains(.inexact))
        }

        @Test(.ownExceptions) func `Get Raised Flags When All`() {
            IEEE.`754`.Exceptions.clear()
            for flag in IEEE.`754`.Exceptions.Flag.allCases {
                IEEE.`754`.Exceptions.raise(flag)
            }
            let raised = IEEE.`754`.Exceptions.raised.flags
            #expect(raised.count == 5)
        }
    }
}

extension `IEEE.754.Exceptions Tests`.Test {
    @Suite(.serialized)
    struct Compatibility {
        @Test(.ownExceptions) func `Invalid Operation Property`() {
            IEEE.`754`.Exceptions.clear()
            #expect(!IEEE.`754`.Exceptions.invalidOperation)
            IEEE.`754`.Exceptions.raise(.invalid)
            #expect(IEEE.`754`.Exceptions.invalidOperation)
        }

        @Test(.ownExceptions) func `Division By Zero Property`() {
            IEEE.`754`.Exceptions.clear()
            #expect(!IEEE.`754`.Exceptions.divisionByZero)
            IEEE.`754`.Exceptions.raise(.divisionByZero)
            #expect(IEEE.`754`.Exceptions.divisionByZero)
        }

        @Test(.ownExceptions) func `Overflow Property`() {
            IEEE.`754`.Exceptions.clear()
            #expect(!IEEE.`754`.Exceptions.overflow)
            IEEE.`754`.Exceptions.raise(.overflow)
            #expect(IEEE.`754`.Exceptions.overflow)
        }

        @Test(.ownExceptions) func `Underflow Property`() {
            IEEE.`754`.Exceptions.clear()
            #expect(!IEEE.`754`.Exceptions.underflow)
            IEEE.`754`.Exceptions.raise(.underflow)
            #expect(IEEE.`754`.Exceptions.underflow)
        }

        @Test(.ownExceptions) func `Inexact Property`() {
            IEEE.`754`.Exceptions.clear()
            #expect(!IEEE.`754`.Exceptions.inexact)
            IEEE.`754`.Exceptions.raise(.inexact)
            #expect(IEEE.`754`.Exceptions.inexact)
        }
    }
}

extension `IEEE.754.Exceptions Tests`.Test {
    @Suite
    struct FlagEnum {
        @Test func `Flag Description`() {
            #expect(IEEE.`754`.Exceptions.Flag.invalid.description == "invalid")
            #expect(IEEE.`754`.Exceptions.Flag.divisionByZero.description == "divisionByZero")
            #expect(IEEE.`754`.Exceptions.Flag.overflow.description == "overflow")
            #expect(IEEE.`754`.Exceptions.Flag.underflow.description == "underflow")
            #expect(IEEE.`754`.Exceptions.Flag.inexact.description == "inexact")
        }

        @Test func `Flag Equality`() {
            #expect(IEEE.`754`.Exceptions.Flag.invalid == .invalid)
            #expect(IEEE.`754`.Exceptions.Flag.invalid != .overflow)
        }

        @Test func `All Cases Count`() {
            #expect(IEEE.`754`.Exceptions.Flag.allCases.count == 5)
        }

        @Test func `All Cases Contains All`() {
            let allCases = IEEE.`754`.Exceptions.Flag.allCases
            #expect(allCases.contains(.invalid))
            #expect(allCases.contains(.divisionByZero))
            #expect(allCases.contains(.overflow))
            #expect(allCases.contains(.underflow))
            #expect(allCases.contains(.inexact))
        }
    }
}

extension `IEEE.754.Exceptions Tests`.Test {
    @Suite(.serialized)
    struct Idempotency {
        @Test(.ownExceptions) func `Raising Twice Has No Effect`() {
            IEEE.`754`.Exceptions.clear()
            IEEE.`754`.Exceptions.raise(.invalid)
            #expect(IEEE.`754`.Exceptions.test(.invalid))

            IEEE.`754`.Exceptions.raise(.invalid)
            #expect(IEEE.`754`.Exceptions.test(.invalid))
        }

        @Test(.ownExceptions) func `Clearing Twice Has No Effect`() {
            IEEE.`754`.Exceptions.clear()
            IEEE.`754`.Exceptions.raise(.overflow)
            IEEE.`754`.Exceptions.clear(.overflow)
            #expect(!IEEE.`754`.Exceptions.test(.overflow))

            IEEE.`754`.Exceptions.clear(.overflow)
            #expect(!IEEE.`754`.Exceptions.test(.overflow))
        }

        @Test(.ownExceptions) func `Clear All On Empty State Has No Effect`() {
            IEEE.`754`.Exceptions.clear()
            #expect(!IEEE.`754`.Exceptions.raised.any)
            IEEE.`754`.Exceptions.clear()
            #expect(!IEEE.`754`.Exceptions.raised.any)
        }
    }
}

extension `IEEE.754.Exceptions Tests`.Test {
    @Suite(.serialized)
    struct Independence {
        @Test(.ownExceptions) func `Flags Are Independent`() {
            IEEE.`754`.Exceptions.clear()

            IEEE.`754`.Exceptions.raise(.invalid)
            #expect(IEEE.`754`.Exceptions.test(.invalid))
            #expect(!IEEE.`754`.Exceptions.test(.divisionByZero))
            #expect(!IEEE.`754`.Exceptions.test(.overflow))
            #expect(!IEEE.`754`.Exceptions.test(.underflow))
            #expect(!IEEE.`754`.Exceptions.test(.inexact))

            IEEE.`754`.Exceptions.raise(.overflow)
            #expect(IEEE.`754`.Exceptions.test(.invalid))
            #expect(!IEEE.`754`.Exceptions.test(.divisionByZero))
            #expect(IEEE.`754`.Exceptions.test(.overflow))
            #expect(!IEEE.`754`.Exceptions.test(.underflow))
            #expect(!IEEE.`754`.Exceptions.test(.inexact))
        }

        @Test(.ownExceptions) func `Clearing One Flag Does Not Affect Others`() {
            IEEE.`754`.Exceptions.clear()
            IEEE.`754`.Exceptions.raise(.invalid)
            IEEE.`754`.Exceptions.raise(.overflow)
            IEEE.`754`.Exceptions.raise(.inexact)

            IEEE.`754`.Exceptions.clear(.overflow)

            #expect(IEEE.`754`.Exceptions.test(.invalid))
            #expect(!IEEE.`754`.Exceptions.test(.overflow))
            #expect(IEEE.`754`.Exceptions.test(.inexact))
        }
    }
}

extension `IEEE.754.Exceptions Tests`.Test {
    @Suite(.serialized)
    struct Thread {
        @Test(.ownExceptions) func `Initial State Is Clean`() {
            IEEE.`754`.Exceptions.clear()
            #expect(!IEEE.`754`.Exceptions.raised.any)
        }

        @Test(.ownExceptions) func `State Can Be Set And Queried`() {
            IEEE.`754`.Exceptions.clear()
            IEEE.`754`.Exceptions.raise(.invalid)
            #expect(IEEE.`754`.Exceptions.test(.invalid))
            IEEE.`754`.Exceptions.clear()
            #expect(!IEEE.`754`.Exceptions.test(.invalid))
        }

        @Test(.ownExceptions, .timeLimit(.minutes(1))) func `Raised Flag Is Visible Across Sibling Tasks Without An Explicit Scope`() async {
            IEEE.`754`.Exceptions.clear()

            await withTaskGroup(of: Void.self) { group in
                group.addTask {
                    IEEE.`754`.Exceptions.raise(.divisionByZero)
                }
            }

            #expect(IEEE.`754`.Exceptions.test(.divisionByZero))

            IEEE.`754`.Exceptions.clear()
        }
    }
}

#if IEEE_754_SHIMS
    import IEEE_754_Shims

    extension `IEEE.754.Exceptions Tests`.Test {
        @Suite(.serialized)
        struct SingleStoreDiscipline {
            @Test(.ownExceptions) func `Raise Does Not Leak Into C Shim Thread Local Store`() {
                ieee754_clear_all_exceptions()
                IEEE.`754`.Exceptions.clear()

                IEEE.`754`.Exceptions.raise(.overflow)

                #expect(IEEE.`754`.Exceptions.test(.overflow))
                #expect(
                    ieee754_test_exception(IEEE754_EXCEPTION_OVERFLOW) == 0,
                    "raise(_:) must write exactly one store; the C-shim thread-local store must stay untouched."
                )

                ieee754_clear_all_exceptions()
            }

            @Test(.ownExceptions) func `C Shim Thread Local Raise Is Not Visible Through Swift Test`() {
                ieee754_clear_all_exceptions()
                IEEE.`754`.Exceptions.clear()

                ieee754_raise_exception(IEEE754_EXCEPTION_INVALID)

                #expect(
                    !IEEE.`754`.Exceptions.test(.invalid),
                    "test(_:) must read exactly one store; it must not observe the separate C-shim thread-local store."
                )

                ieee754_clear_all_exceptions()
            }

            @Test(.ownExceptions) func `Clear Does Not Touch C Shim Thread Local Store`() {
                ieee754_clear_all_exceptions()
                IEEE.`754`.Exceptions.clear()

                ieee754_raise_exception(IEEE754_EXCEPTION_UNDERFLOW)
                IEEE.`754`.Exceptions.raise(.underflow)
                IEEE.`754`.Exceptions.clear(.underflow)

                #expect(!IEEE.`754`.Exceptions.test(.underflow))
                #expect(
                    ieee754_test_exception(IEEE754_EXCEPTION_UNDERFLOW) == 1,
                    "clear(_:) must clear exactly the Swift-side store; the C-shim thread-local store is separate and opt-in."
                )

                ieee754_clear_all_exceptions()
            }
        }
    }
#endif
