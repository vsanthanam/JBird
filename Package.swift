// swift-tools-version: 6.4

import CompilerPluginSupport
import PackageDescription

let swiftSettings: [SwiftSetting] = [
    .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
    .enableUpcomingFeature("ExistentialAny"),
    .enableUpcomingFeature("MemberImportVisibility")
]

#if canImport(Darwin)
    let exclude: [String] = []
    let resources: [Resource] = [
        .process("PrivacyInfo.xcprivacy")
    ]
#else
    let exclude: [String] = [
        "PrivacyInfo.xcprivacy"
    ]
    let resources: [Resource] = []
#endif

let package = Package(
    name: "JBird",
    platforms: [
        .macOS(.v14),
        .macCatalyst(.v17),
        .iOS(.v17),
        .watchOS(.v10),
        .tvOS(.v17),
        .visionOS(.v2)
    ],
    products: [
        .library(
            name: "JBird",
            targets: [
                "JBird"
            ]
        ),
        .library(
            name: "JBirdCore",
            targets: [
                "JBirdCore"
            ]
        ),
        .library(
            name: "JBirdBuilders",
            targets: [
                "JBirdBuilders"
            ]
        ),
        .library(
            name: "JBirdMacros",
            targets: [
                "JBirdMacros"
            ]
        ),
        .library(
            name: "JBirdCodableSupport",
            targets: [
                "JBirdCodableSupport"
            ]
        ),
        .library(
            name: "JBirdCombineSupport",
            targets: [
                "JBirdCombineSupport"
            ]
        )
    ],
    traits: [
        .default(
            enabledTraits: [
                "DeclarativeAPI",
                "ConformanceMacros",
                "CodableSupport"
            ]
        ),
        .trait(
            name: "DeclarativeAPI",
            description:
            """
            Adds the declarative result builder API for composing JSON values, provided by the JBirdBuilders module.
            """
        ),
        .trait(
            name: "ConformanceMacros",
            description:
            """
            Adds macros that generate JSONRepresentable conformances, provided by the JBirdMacros module.
            """
        ),
        .trait(
            name: "CodableSupport",
            description:
            """
            Adds encoders and decoders for Codable types, provided by the JBirdCodableSupport module.
            """
        ),
        .trait(
            name: "CombineSupport",
            description:
            """
            """
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/swiftlang/swift-syntax.git",
            from: "604.0.0"
        ),
        .package(
            url: "https://github.com/swiftlang/swift-docc-plugin.git",
            from: "1.5.0"
        )
    ],
    targets: [
        .target(
            name: "JBird",
            dependencies: [
                "JBirdCore",
                .target(
                    name: "JBirdBuilders",
                    condition: .when(
                        traits: ["DeclarativeAPI"]
                    )
                ),
                .target(
                    name: "JBirdMacros",
                    condition: .when(
                        traits: ["ConformanceMacros"]
                    )
                ),
                .target(
                    name: "JBirdCodableSupport",
                    condition: .when(
                        traits: ["CodableSupport"]
                    )
                ),
                .target(
                    name: "JBirdCombineSupport",
                    condition: .when(
                        traits: ["CombineSupport"]
                    )
                )
            ],
            exclude: exclude,
            resources: resources,
            swiftSettings: swiftSettings
        ),
        .testTarget(
            name: "JBirdTests",
            dependencies: [
                "JBird"
            ],
            swiftSettings: swiftSettings
        ),
        .target(
            name: "JBirdCore",
            exclude: exclude,
            resources: resources,
            swiftSettings: swiftSettings
        ),
        .testTarget(
            name: "JBirdCoreTests",
            dependencies: [
                "JBirdCore"
            ],
            resources: [
                .copy("Resources/JSONTestSuite")
            ],
            swiftSettings: swiftSettings
        ),
        .target(
            name: "JBirdBuilders",
            dependencies: [
                "JBirdCore"
            ],
            exclude: exclude,
            resources: resources,
            swiftSettings: swiftSettings
        ),
        .testTarget(
            name: "JBirdBuildersTests",
            dependencies: [
                "JBirdBuilders",
                "JBirdCore"
            ],
            swiftSettings: swiftSettings
        ),
        .target(
            name: "JBirdMacros",
            dependencies: [
                "JBirdMacrosCompilerPlugin",
                "JBirdCore",
                "JBirdBuilders"
            ],
            exclude: exclude,
            resources: resources,
            swiftSettings: swiftSettings
        ),
        .testTarget(
            name: "JBirdMacrosTests",
            dependencies: [
                "JBirdMacros",
                "JBirdCore",
                "JBirdBuilders"
            ],
            swiftSettings: swiftSettings
        ),
        .macro(
            name: "JBirdMacrosCompilerPlugin",
            dependencies: [
                .product(
                    name: "SwiftCompilerPlugin",
                    package: "swift-syntax"
                ),
                .product(
                    name: "SwiftSyntax",
                    package: "swift-syntax"
                ),
                .product(
                    name: "SwiftSyntaxBuilder",
                    package: "swift-syntax"
                ),
                .product(
                    name: "SwiftSyntaxMacros",
                    package: "swift-syntax"
                )
            ],
            swiftSettings: swiftSettings
        ),
        .testTarget(
            name: "JBirdMacrosCompilerPluginTests",
            dependencies: [
                "JBirdMacrosCompilerPlugin",
                .product(
                    name: "SwiftSyntaxMacrosTestSupport",
                    package: "swift-syntax"
                )
            ],
            swiftSettings: swiftSettings
        ),
        .target(
            name: "JBirdCodableSupport",
            dependencies: [
                "JBirdCore"
            ],
            exclude: exclude,
            resources: resources,
            swiftSettings: swiftSettings
        ),
        .testTarget(
            name: "JBirdCodableSupportTests",
            dependencies: [
                "JBirdCodableSupport",
                "JBirdCore"
            ],
            swiftSettings: swiftSettings
        ),
        .target(
            name: "JBirdCombineSupport",
            dependencies: [
                "JBirdCodableSupport",
                "JBirdCore"
            ],
            exclude: exclude,
            resources: resources,
            swiftSettings: swiftSettings
        ),
        .testTarget(
            name: "JBirdCombineSupportTests",
            dependencies: [
                "JBirdCombineSupport",
                "JBirdCodableSupport",
                "JBirdCore"
            ],
            swiftSettings: swiftSettings
        )
    ],
    swiftLanguageModes: [.v6]
)
