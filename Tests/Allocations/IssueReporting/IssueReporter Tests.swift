#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IssueReporting
    import Testing

    private struct Failure: Swift.Error {}

    private struct Silent: IssueReporter {
        func reportIssue(
            _ message: @autoclosure () -> String?,
            severity: IssueSeverity,
            fileID: StaticString,
            filePath: StaticString,
            line: UInt,
            column: UInt
        ) {
            Benchmark.consume(message())
        }
    }

    extension Allocations {
        @Testing::Test
        func `IssueReporter, what it gives a reporter that states only one method`() {
            let reporter = Silent()
            let failure: any Swift.Error = Failure()
            Self.record("IssueReporter.reportIssue(_:fileID:filePath:line:column:)", expected: 0) {
                reporter.reportIssue("message", fileID: #fileID, filePath: #filePath, line: #line, column: #column)
            }
            Self.record("IssueReporter.reportIssue(_:_:fileID:filePath:line:column:)", expected: 0) {
                reporter.reportIssue(failure, "message", fileID: #fileID, filePath: #filePath, line: #line, column: #column)
            }
            Self.record("IssueReporter.expectIssue(_:fileID:filePath:line:column:)", expected: 0) {
                reporter.expectIssue("message", fileID: #fileID, filePath: #filePath, line: #line, column: #column)
            }
            Self.record("IssueReporter.expectIssue(_:_:fileID:filePath:line:column:)", expected: 0) {
                reporter.expectIssue(failure, "message", fileID: #fileID, filePath: #filePath, line: #line, column: #column)
            }
        }

        @Testing::Test
        func `_DefaultReporter, each method it states`() {
            let reporter: _DefaultReporter = .default
            let failure: any Swift.Error = Failure()
            Self.record("_DefaultReporter.expectIssue(_:fileID:filePath:line:column:)", expected: 0) {
                reporter.expectIssue("message", fileID: #fileID, filePath: #filePath, line: #line, column: #column)
            }
            Self.record("_DefaultReporter.reportIssue(_:severity:fileID:filePath:line:column:)", expected: 0) {
                reporter.reportIssue(
                    "message",
                    severity: .error,
                    fileID: #fileID,
                    filePath: #filePath,
                    line: #line,
                    column: #column
                )
            }
            Self.record("_DefaultReporter.reportIssue(_:_:fileID:filePath:line:column:)", expected: 0) {
                reporter.reportIssue(failure, "message", fileID: #fileID, filePath: #filePath, line: #line, column: #column)
            }
        }

        @Testing::Test
        func `withIssueReporters, around an empty operation`() {
            let reporters: [any IssueReporter] = [Silent()]
            Self.record("withIssueReporters(_: [any IssueReporter], operation: () throws -> R)", expected: 0) {
                withIssueReporters(reporters) {}
            }
            Self.record("withIssueReporters(_: [any IssueReporter], operation: () async throws -> R)", expected: 0) {
                await withIssueReporters(reporters) { () async -> Void in }
            }
        }
    }
#endif
