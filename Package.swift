// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "ieee-754",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(
            name: "IEEE 754",
            targets: ["IEEE 754"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ieee", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/binary",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/standard-library-extensions",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/decimal",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/dependency",
            branch: "main"
        ),
    ],
    targets: [
        .target(
            name: "IEEE 754 Shims",
            dependencies: []
        ),
        .target(
            name: "IEEE 754",
            dependencies: [
                .product(name: "IEEE", package: "ieee"),
                .product(name: "Binary", package: "binary"),
                .product(name: "Decimal", package: "decimal"),
                .product(name: "Dependency", package: "dependency"),
                .target(
                    name: "IEEE 754 Shims",
                    condition: .when(platforms: [.macOS, .linux, .iOS, .tvOS, .watchOS])
                ),
            ],

            swiftSettings: [
                .define(
                    "IEEE_754_SHIMS",
                    .when(platforms: [.macOS, .linux, .iOS, .tvOS, .watchOS])
                )
            ]
        ),
        .testTarget(
            name: "IEEE 754 Tests",
            dependencies: [
                .target(name: "IEEE 754"),
                .product(name: "Binary", package: "binary"),
                .product(name: "Dependency", package: "dependency"),
                .product(
                    name: "Standard Library Extensions",
                    package: "standard-library-extensions"
                ),
                .target(
                    name: "IEEE 754 Shims",
                    condition: .when(platforms: [.macOS, .linux, .iOS, .tvOS, .watchOS])
                ),
            ],

            swiftSettings: [
                .define(
                    "IEEE_754_SHIMS",
                    .when(platforms: [.macOS, .linux, .iOS, .tvOS, .watchOS])
                )
            ]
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
