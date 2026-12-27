#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IssueReporting
    import Testing

    private struct Failure: Swift.Error {}

    extension Allocations {
        @Testing::Test
        func `unimplemented, for a closure that does not suspend`() {
            Self.record(
                "unimplemented(_: String, placeholder: Result, fileID: StaticString, filePath: StaticString, function: StaticString, line: UInt, column: UInt)",
                expected: 0
            ) {
                let closure: @Sendable (Int) -> Int = unimplemented("message", placeholder: 0)
                Benchmark.consume(closure)
            }
            Self.record(
                "unimplemented(_: String, fileID: StaticString, filePath: StaticString, function: StaticString, line: UInt, column: UInt)",
                expected: 0
            ) {
                let closure: @Sendable (Int) throws -> Int = unimplemented("message")
                Benchmark.consume(closure)
            }
            Self.record(
                "unimplemented(_: String, throwing: Failure, fileID: StaticString, filePath: StaticString, function: StaticString, line: UInt, column: UInt)",
                expected: 0
            ) {
                let closure: @Sendable (Int) throws(Failure) -> Int = unimplemented("message", throwing: Failure())
                Benchmark.consume(closure)
            }
        }
    }
#endif
