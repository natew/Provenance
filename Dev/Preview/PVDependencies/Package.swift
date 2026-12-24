// swift-tools-version:6.1
import PackageDescription

// PVDependencies ships these two open-source libraries as Apple binaries, which a browser
// cannot run. The preview builds the same versions from their own packages instead.
let package = Package(
    name: "PVDependencies",
    platforms: [.iOS(.v17), .tvOS(.v17), .macOS(.v14), .macCatalyst(.v17), .watchOS(.v9), .visionOS(.v1)],
    products: [
        .library(name: "ZIPFoundation", targets: ["PreviewZIPFoundation"]),
        .library(name: "SQLite", targets: ["PreviewSQLite"]),
    ],
    dependencies: [
        .package(url: "https://github.com/weichsel/ZIPFoundation.git", exact: "0.9.20"),
        .package(url: "https://github.com/stephencelis/SQLite.swift.git", exact: "0.17.0", traits: ["SystemSQLite"]),
    ],
    targets: [
        .target(name: "PreviewZIPFoundation", dependencies: [.product(name: "ZIPFoundation", package: "ZIPFoundation")]),
        .target(name: "PreviewSQLite", dependencies: [.product(name: "SQLite", package: "SQLite.swift")]),
    ]
)
