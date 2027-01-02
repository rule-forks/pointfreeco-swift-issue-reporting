# pointfreeco-swift-issue-reporting

A fork of [pointfreeco/swift-issue-reporting](https://github.com/pointfreeco/swift-issue-reporting) 2.1.2: its API over rule.codes' packages. Not affiliated with pointfreeco.

The original is the work of pointfreeco, under the MIT licence, and is available at the link above. Its code in this fork keeps that licence and its notice (`LICENSE-MIT`). rule.codes' own code is under the AGPL 3.0 only, so the package as a whole is under the AGPL 3.0 (`LICENSE`), or under the [commercial licence](https://rule.codes/licence), which is not on sale yet.

The API of Point-Free's [swift-issue-reporting](https://github.com/pointfreeco/swift-issue-reporting) 2.1.2, over rule.codes.

Code that is written against Point-Free's library builds against this one when its manifest changes the lines below. The modules are still `IssueReporting` and `IssueReportingTestSupport`, and Point-Free's own tests pass against it.

| Point-Free's name | What gives it here |
|---|---|
| `IssueReportingTestSupport`: recording an issue in Swift Testing (what `reportIssue` does in a Swift test) | `Test.Apple.record` of rule.codes' [test](https://github.com/rule-codes/test) |
| Finding the test frameworks' functions at run time, on Apple platforms | `Loader.Symbol.lookup` of rule.codes' [kernel](https://github.com/rule-codes/kernel) |
| `reportIssue`, `withErrorReporting`, `withIssueContext`, `withExpectedIssue`, `unimplemented`, `IssueReporter` and its reporters, `TestContext` | Point-Free's code: rule.codes has no runtime issue reporting outside tests |
| Recording an error in Swift Testing, and everything in XCTest | Point-Free's code |
| Finding the test frameworks' functions on Linux, Android and Windows | Point-Free's code: rule.codes' loader does not open a library by name on every platform |

```swift
// Point-Free's package
.package(url: "https://github.com/pointfreeco/swift-issue-reporting", from: "2.1.2")
.product(name: "IssueReporting", package: "swift-issue-reporting")

// This fork
.package(url: "https://github.com/rule-forks/pointfreeco-swift-issue-reporting", branch: "main")
.product(name: "IssueReporting", package: "pointfreeco-swift-issue-reporting")
```

On Apple platforms the manifest also declares at least version 27 for each platform it builds for, because this package does:

```swift
platforms: [.macOS("27.0"), .iOS("27.0")]
```

SwiftPM names a package by the last part of its URL, so the `package:` name changes in every product the manifest takes from it. Where another dependency still takes `https://github.com/pointfreeco/swift-issue-reporting`, the root package also sets a mirror, and SwiftPM fetches this fork in its place. SwiftPM matches the address as the other dependency writes it, with or without `.git` at the end, so set the line that fits, or both:

```sh
swift package config set-mirror --original https://github.com/pointfreeco/swift-issue-reporting --mirror https://github.com/rule-forks/pointfreeco-swift-issue-reporting
swift package config set-mirror --original https://github.com/pointfreeco/swift-issue-reporting.git --mirror https://github.com/rule-forks/pointfreeco-swift-issue-reporting
```

A dependency that names a version of the upstream then takes this fork's `main` as well, because the root package names that branch. A scratch package on Linux with Swift 6.4.4 proved the dependency, product and mirror lines on 23 December 2026: with the mirror it builds, and without it SwiftPM refuses two packages with the same modules.

On Apple platforms a mirror helps only where the package that takes the original declares version 27 too: SwiftPM refuses a package that depends on one with a higher minimum version than its own. Most libraries declare a lower one, and such a library needs a fork of its own before it can stand beside this one there. Linux has no such limit.

Name the branch `main`: there are no version tags until rule.codes' packages have theirs. It builds with Swift 6.4 for Linux and for macOS, iOS, tvOS, watchOS and visionOS 27.

No rule.codes package depends on this one.

## What differs from Point-Free's package

- behaviour `IssueReportingTestSupport`: `IssueReportingTestSupport` is a static library here except on Windows, where only a dynamic one can be looked up at run time; Point-Free's is a dynamic one everywhere. With a dynamic one, SwiftPM's default build system builds the rule.codes packages beneath it as dynamic libraries too, and those do not link ([rule-codes/toolchain-issues#98](https://github.com/rule-codes/toolchain-issues/issues/98)). It becomes dynamic on the other platforms again when that is fixed.

## Notice

The names, documentation and the code marked above as Point-Free's are Point-Free's, under the MIT licence in `LICENSE-MIT`. Each file that comes from the upstream keeps its header.

## License

- rule.codes' own code: the AGPL 3.0 only (`LICENSE`), or the [commercial licence](https://rule.codes/licence), which is not on sale yet.
- The original's code: the MIT licence (`LICENSE-MIT`).
