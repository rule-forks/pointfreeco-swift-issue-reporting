// swift-tools-version: 6.4

import PackageDescription

// The support library is linked statically, except on Windows: there only a DLL exports the symbols
// IssueReporting looks up at run time (the upstream's shape). rule-codes/toolchain-issues#98 keeps it static elsewhere.
#if os(Windows)
    let testSupportType: Product.Library.LibraryType? = .dynamic
#else
    let testSupportType: Product.Library.LibraryType? = nil
#endif

let package = Package(
    name: "pointfreeco-swift-issue-reporting",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "IssueReporting", targets: ["IssueReporting"]),
        .library(name: "IssueReportingTestSupport", type: testSupportType, targets: ["IssueReportingTestSupport"]),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/test", branch: "main", traits: ["Text"]),
        .package(url: "https://github.com/rule-codes/kernel", branch: "main", traits: [.defaults, "Loader"]),
        .package(url: "https://github.com/rule-codes/text", branch: "main"),
        .package(url: "https://github.com/rule-codes/path", branch: "main"),
        .package(url: "https://github.com/rule-codes/source", branch: "main"),
    ],
    targets: [
        .target(
            name: "IssueReporting",
            dependencies: [
                .product(name: "Kernel Loader", package: "kernel")
            ]
        ),
        .target(
            name: "IssueReportingTestSupport",
            dependencies: [
                .product(name: "Path", package: "path"),
                .product(name: "Source", package: "source"),
                .product(name: "Test", package: "test"),
                .product(name: "Test Apple", package: "test"),
                .product(name: "Text", package: "text"),
            ]
        ),
        .testTarget(
            name: "IssueReportingTests",
            dependencies: [
                .target(name: "IssueReporting"),
                .target(name: "IssueReportingTestSupport"),
            ]
        ),
        .testTarget(
            name: "IssueReportingTestsNoSupport",
            dependencies: [
                .target(name: "IssueReporting")
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro, .test].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}

for target in package.targets where target.type == .test {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("ImmutableWeakCaptures"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
        ]
}
