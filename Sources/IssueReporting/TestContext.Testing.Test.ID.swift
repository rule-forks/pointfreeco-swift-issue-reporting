extension TestContext.Testing.Test {
    // SAFETY: `rawValue` is immutable, and only this module makes an `ID`, from Swift Testing's
    // test id, which is `Sendable`; `AnyHashable` erases that conformance.
    public struct ID: Equatable, Hashable, @unchecked Sendable {
        public let rawValue: AnyHashable
    }
}
