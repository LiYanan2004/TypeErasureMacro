// swift-tools-version: 6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription
import CompilerPluginSupport

let package = Package(
    name: "TypeErasureMacro",
    platforms: [
        .macOS(.v10_15),
        .iOS(.v13),
        .tvOS(.v13),
        .watchOS(.v6),
        .macCatalyst(.v13)
    ],
    products: [
        .library(
            name: "TypeErasure",
            targets: ["TypeErasure"]
        ),
        .executable(
            name: "TypeErasureMacroClient",
            targets: ["TypeErasureMacroClient"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/swift-precompiled/swift-syntax.git", branch: "release/6.1"),
    ],
    targets: [
        .macro(
            name: "TypeErasureMacro",
            dependencies: [
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax")
            ]
        ),
        .target(
            name: "TypeErasure",
            dependencies: ["TypeErasureMacro"]
        ),
        .executableTarget(
            name: "TypeErasureMacroClient",
            dependencies: ["TypeErasure"]
        ),
        .testTarget(
            name: "TypeErasureMacroTests",
            dependencies: [
                "TypeErasureMacro",
                .product(name: "SwiftSyntaxMacrosTestSupport", package: "swift-syntax"),
            ]
        ),
    ]
)
