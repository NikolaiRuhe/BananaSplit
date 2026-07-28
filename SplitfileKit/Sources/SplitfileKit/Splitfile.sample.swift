import Foundation

extension Splitfile {
    public static let sample: Self = try! .init(
        name: "Sample",
        sampleSplitfileString.data(using: .utf8)!
    )
}

let sampleSplitfileString = """
//--- README.md
# SwiftPM package from split-file

A complete SwiftPM package, created from a single text file with `split-file`
from the LLVM toolchain.

//--- .gitignore
.DS_Store
/.build
/Packages
xcuserdata/
DerivedData/
.swiftpm/configuration/registries.json
.swiftpm/xcode/package.xcworkspace/contents.xcworkspacedata
.netrc

//--- Package.swift
// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "TestPackage",
    targets: [
        .executableTarget(
            name: "CLI",
        ),
        .testTarget(
            name: "CLITests",
            dependencies: ["CLI"],
        ),
    ]
)

//--- Sources/CLI/App.swift
@main
struct App {
    static func main() {
        print("Hello, world!")
    }
}

//--- Tests/CLITests/CLITests.swift
import CLI
import Testing

@Test func example() async throws {
    #expect(1 == 1)
}
"""
