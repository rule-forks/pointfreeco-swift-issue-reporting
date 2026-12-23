import Foundation
import Synchronization

@usableFromInline
final class FailureObserver: Sendable {

    // SAFETY: a failure is counted synchronously from any thread that shares the task-local observer.
    private let count: Mutex<Int>

    @usableFromInline
    init(count: Int = 0) {
        self.count = Mutex(count)
    }
}

extension FailureObserver {
    @TaskLocal public static var current: FailureObserver?

    @usableFromInline
    func withLock<R: Sendable>(_ body: (inout Int) -> R) -> R {
        count.withLock { body(&$0) }
    }
}
