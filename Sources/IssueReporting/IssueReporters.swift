internal import Synchronization

public enum IssueReporters {
}

public func withIssueReporters<R>(
    _ reporters: [any IssueReporter],
    operation: () throws -> R
) rethrows -> R {
    try IssueReporters.$_current.withValue(IssueReporters.Current(reporters), operation: operation)
}

public func withIssueReporters<R>(
    _ reporters: [any IssueReporter],
    operation: () async throws -> R
) async rethrows -> R {
    try await IssueReporters.$_current.withValue(IssueReporters.Current(reporters), operation: operation)
}

extension IssueReporters {
    public static var current: [any IssueReporter] {
        get { _current.reporters.withLock { $0 } }
        set { _current.reporters.withLock { $0 = newValue } }
    }

    @TaskLocal fileprivate static var _current = Current([.default])

    fileprivate final class Current: Sendable {
        // SAFETY: the reporters are set and read from synchronous code on any thread that shares the task-local box.
        fileprivate let reporters: Mutex<[any IssueReporter]>

        fileprivate init(_ reporters: [any IssueReporter]) {
            self.reporters = Mutex(reporters)
        }
    }
}
