public enum TestContext: Equatable, Sendable {
    case swiftTesting(Testing?)

    case xcTest
}

extension TestContext {
    public static var current: Self? {
        guard isTesting else { return nil }
        guard let currentTest = _currentTest() else {
            return .xcTest
        }
        return .swiftTesting(Testing(id: currentTest.id, traits: currentTest.traits))
    }

    public var isSwiftTesting: Bool {
        guard case .swiftTesting = self
        else { return false }
        return true
    }
}

extension TestContext.Testing {
    fileprivate init(id: AnyHashable, traits: [any Sendable]) {
        self.init(test: Test(id: Test.ID(rawValue: id), traits: traits))
    }
}
