// swift-tools-version: 6.4
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

enum Source: String {
    case release
    case main
    case local
}

let source: Source? = if Context.environment["JBIRD_SOURCE"] == "release" {
    .release
} else if Context.environment["JBIRD_SOURCE"] == "main" {
    .main
} else if Context.environment["JBIRD_SOURCE"] == "local" {
    .local
} else {
    nil
}

if let source {
    print("🧪 Benchmark source: \(source.rawValue)")
} else {
    print("⚠️ No benchmark source configured, using `local`")
}

let jbird: PackageDescription.Package.Dependency = switch source {
case .release:
    .package(
        url: "https://github.com/vsanthanam/JBird.git",
        exact: "4.2.0"
    )
case .main:
    .package(
        url: "https://github.com/vsanthanam/JBird.git",
        branch: "main"
    )
case .local, .none:
    .package(
        name: "JBird",
        path: "../"
    )
}

let package = Package(
    name: "Benchmarks",
    platforms: [
        .macOS(.v14)
    ],
    dependencies: [
        .package(
            url: "https://github.com/ordo-one/benchmark",
            exact: "1.38.1"
        ),
        jbird,
        .package(
            url: "https://github.com/modswift/Freddy.git",
            exact: "3.0.58"
        ),
        .package(
            url: "https://github.com/SwiftyJSON/SwiftyJSON.git",
            exact: "5.0.2"
        ),
        .package(
            url: "https://github.com/orlandos-nl/swift-json.git",
            exact: "2.5.4"
        ),
        .package(
            url: "https://github.com/reers/ReerJSON.git",
            exact: "1.2.2"
        )
    ],
    targets: [
        .target(
            name: "BenchmarkSupport",
            path: "Support",
            resources: [
                .copy("Fixtures")
            ]
        ),
        .executableTarget(
            name: "ParseBenchmarks",
            dependencies: [
                "BenchmarkSupport",
                .product(
                    name: "Benchmark",
                    package: "benchmark"
                ),
                .product(
                    name: "JBird",
                    package: "JBird"
                ),
                "Freddy",
                "SwiftyJSON",
                .product(
                    name: "IkigaJSON",
                    package: "swift-json"
                ),
                .product(
                    name: "ReerJSON",
                    package: "ReerJSON"
                )
            ],
            path: "ParseBenchmarks",
            plugins: [
                .plugin(
                    name: "BenchmarkPlugin",
                    package: "benchmark"
                )
            ]
        ),
        .executableTarget(
            name: "DecodeBenchmarks",
            dependencies: [
                "BenchmarkSupport",
                .product(
                    name: "Benchmark",
                    package: "benchmark"
                ),
                .product(
                    name: "JBird",
                    package: "JBird"
                ),
                .product(
                    name: "ReerJSON",
                    package: "ReerJSON"
                )
            ],
            path: "DecodeBenchmarks",
            plugins: [
                .plugin(
                    name: "BenchmarkPlugin",
                    package: "benchmark"
                )
            ]
        ),
        .executableTarget(
            name: "EncodeBenchmarks",
            dependencies: [
                "BenchmarkSupport",
                .product(
                    name: "Benchmark",
                    package: "benchmark"
                ),
                .product(
                    name: "JBird",
                    package: "JBird"
                ),
                .product(
                    name: "ReerJSON",
                    package: "ReerJSON"
                )
            ],
            path: "EncodeBenchmarks",
            plugins: [
                .plugin(
                    name: "BenchmarkPlugin",
                    package: "benchmark"
                )
            ]
        )
    ]
)
