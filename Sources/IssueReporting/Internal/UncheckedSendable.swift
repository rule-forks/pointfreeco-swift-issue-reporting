// SAFETY: the box carries a function looked up from a loaded image and an image handle; this
// module writes neither after the box is made, and each stays valid for the life of the process.
@propertyWrapper
@usableFromInline
struct UncheckedSendable<Value>: @unchecked Sendable {
    @usableFromInline
    var wrappedValue: Value
    init(wrappedValue value: Value) {
        self.wrappedValue = value
    }
}
