extension TestContext.Testing {
    public struct Test: Equatable, Hashable, Identifiable, Sendable {
        public let id: ID
        public let traits: [any Sendable]
    }
}

extension TestContext.Testing.Test {
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.id == rhs.id
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
