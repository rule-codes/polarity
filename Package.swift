// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "polarity",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Polarity", targets: ["Polarity"])
    ],
    dependencies: [
        .package(
            url: "https://github.com/rule-codes/pair",
            branch: "main"
        )
    ],
    targets: [
        .target(
            name: "Polarity",
            dependencies: [
                .product(name: "Pair", package: "pair")
            ],
            path: "Sources/Polarity"
        ),
        .testTarget(
            name: "Polarity Tests",
            dependencies: [
                .target(name: "Polarity"),
                .product(name: "Pair", package: "pair"),
            ],
            path: "Tests/Polarity Tests"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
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
