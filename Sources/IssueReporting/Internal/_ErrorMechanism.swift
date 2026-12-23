@rethrows
@usableFromInline
protocol _ErrorMechanism {
    associatedtype Output
    func get() throws -> Output
}
extension _ErrorMechanism {
    func _rethrowError() rethrows -> Never {
        _ = try _rethrowGet()
        rethrownErrorSucceeded()
    }
    @usableFromInline
    func _rethrowGet() rethrows -> Output {
        return try get()
    }
}
extension Result: _ErrorMechanism {}

private func rethrownErrorSucceeded(
    file: StaticString = #file,
    line: UInt = #line
) -> Never {
    fatalError("A rethrown error cannot succeed", file: file, line: line)
}
