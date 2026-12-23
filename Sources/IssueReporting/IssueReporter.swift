internal import Synchronization

public protocol IssueReporter: Sendable {
    func reportIssue(
        _ message: @autoclosure () -> String?,
        severity: IssueSeverity,
        fileID: StaticString,
        filePath: StaticString,
        line: UInt,
        column: UInt
    )

    func reportIssue(
        _ error: any Swift.Error,
        _ message: @autoclosure () -> String?,
        fileID: StaticString,
        filePath: StaticString,
        line: UInt,
        column: UInt
    )

    func expectIssue(
        _ message: @autoclosure () -> String?,
        fileID: StaticString,
        filePath: StaticString,
        line: UInt,
        column: UInt
    )

    func expectIssue(
        _ error: any Swift.Error,
        _ message: @autoclosure () -> String?,
        fileID: StaticString,
        filePath: StaticString,
        line: UInt,
        column: UInt
    )

    func reportIssue(
        _ message: @autoclosure () -> String?,
        fileID: StaticString,
        filePath: StaticString,
        line: UInt,
        column: UInt
    )
}

extension IssueReporter {
    @_transparent
    public func reportIssue(
        _ message: @autoclosure () -> String?,
        fileID: StaticString,
        filePath: StaticString,
        line: UInt,
        column: UInt
    ) {
        reportIssue(
            message(),
            severity: .error,
            fileID: fileID,
            filePath: filePath,
            line: line,
            column: column
        )
    }

    @_transparent
    public func reportIssue(
        _ error: any Swift.Error,
        _ message: @autoclosure () -> String?,
        fileID: StaticString,
        filePath: StaticString,
        line: UInt,
        column: UInt
    ) {
        reportIssue(
            "Caught error: \(error)\(message().map { ": \($0)" } ?? "")",
            severity: .error,
            fileID: fileID,
            filePath: filePath,
            line: line,
            column: column
        )
    }

    public func expectIssue(
        _ message: @autoclosure () -> String?,
        fileID: StaticString,
        filePath: StaticString,
        line: UInt,
        column: UInt
    ) {}

    public func expectIssue(
        _ error: any Swift.Error,
        _ message: @autoclosure () -> String?,
        fileID: StaticString,
        filePath: StaticString,
        line: UInt,
        column: UInt
    ) {
        expectIssue(
            "Caught error: \(error)\(message().map { ": \($0)" } ?? "")",
            fileID: fileID,
            filePath: filePath,
            line: line,
            column: column
        )
    }
}
