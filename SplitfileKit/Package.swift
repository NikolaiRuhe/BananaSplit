// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "SplitfileKit",
    platforms: [.macOS(.v26)],
    products: [
        .library(
            name: "SplitfileKit",
            targets: ["SplitfileKit"]
        ),
    ],
    targets: [
        .target(
            name: "SplitfileKit",
        ),
        .testTarget(
            name: "SplitfileKitTests",
            dependencies: ["SplitfileKit"],
        ),
    ]
)
