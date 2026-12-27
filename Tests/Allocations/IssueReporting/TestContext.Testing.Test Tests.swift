#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IssueReporting
    import Testing

    extension Allocations {
        @Testing::Test
        func `TestContext.Testing.Test, compared and hashed`() {
            // SAFETY: the library makes such a value only from the running test, which it knows only beside its test
            // support library. The struct stores an `AnyHashable` and an array of traits, in this order, as the tuple does.
            let stored: (id: AnyHashable, traits: [any Sendable]) = (AnyHashable("a test's id"), [])
            let test = unsafe unsafeBitCast(stored, to: TestContext.Testing.Test.self)
            Self.record("TestContext.Testing.Test.==(_:_:)", expected: 0) {
                Benchmark.consume(test == test)
            }
            Self.record("TestContext.Testing.Test.hash(into:)", expected: 0) {
                var hasher = Hasher()
                test.hash(into: &hasher)
                Benchmark.consume(hasher.finalize())
            }
        }
    }
#endif
