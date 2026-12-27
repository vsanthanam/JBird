// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "Fuzzer",
    platforms: [
        .macOS(.v14)
    ],
    dependencies: [
        .package(
            name: "JBird",
            path: "../"
        )
    ],
    targets: [
        .executableTarget(
            name: "Fuzzer",
            dependencies: [
                .product(
                    name: "JBirdCore",
                    package: "JBird"
                ),
                .product(
                    name: "JBirdCodableSupport",
                    package: "JBird"
                )
            ],
            swiftSettings: [
                .unsafeFlags(
                    [
                        "-parse-as-library"
                    ]
                )
            ]
        )
    ]
)
