public import Synchronization

@usableFromInline final class ExpectationIssueReporter: IssueReporter {
    // SAFETY: a reporter is called synchronously from any thread the body under test starts, so no actor can hold the issues.
    @usableFromInline let issues = Mutex<[ReportedIssue]>([])
    @usableFromInline init() {}
}

extension ExpectationIssueReporter {
    @usableFromInline func reportIssue(
        _ message: @autoclosure () -> String?,
        severity: IssueSeverity,
        fileID: StaticString,
        filePath: StaticString,
        line: UInt,
        column: UInt
    ) {
        let message = message() ?? ""
        issues.withLock {
            $0.append(
                ReportedIssue(
                    description: "Issue reported\(message.isEmpty ? "" : ": \(message)")",
                    severity: severity,
                    fileID: fileID,
                    filePath: filePath,
                    line: line,
                    column: column
                )
            )
        }
    }
}
