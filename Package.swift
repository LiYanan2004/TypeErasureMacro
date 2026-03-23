// swift-tools-version:5.9.0

import PackageDescription
import Foundation
import CompilerPluginSupport

let package = Package(
    name: "TypeErasureMacro",
    platforms: [
        .macOS("10.15"),
        .iOS("13.0"),
        .tvOS("13.0"),
        .watchOS("6.0"),
        .macCatalyst("13.0")
    ],
    products: [
        .library(
            name: "TypeErasureMacro",
            targets: ["TypeErasureMacro_Aggregation"]
        ),
        .executable(
            name: "TypeErasureMacroClient",
            targets: ["TypeErasureMacroClient"]
        )
    ],
    targets: [
        .macro(
            name: "TypeErasureMacroMacros",
            dependencies: ["TypeErasureMacroMacros_Dependencies"],
            path: "Macros/TypeErasureMacroMacros"
        ),
        .binaryTarget(
            name: "TypeErasureMacroMacros_Dependencies",
            url: "https://github.com/liyanan2004/TypeErasureMacro/releases/download/liyanan2004-TypeErasureMacro-Release-9f5795d/TypeErasureMacroMacros_Dependencies.xcframework.zip",
            checksum: "0b06da53ac897c77bdea6a5cc7d013bb8924e5d967cc9d86783867e4b0e35db2"
        ),
        .target(
            name: "TypeErasureMacro_Aggregation",
            dependencies: ["TypeErasureMacro", "TypeErasureMacroMacros"]
        ),
        .binaryTarget(
            name: "TypeErasureMacro",
            url: "https://github.com/liyanan2004/TypeErasureMacro/releases/download/liyanan2004-TypeErasureMacro-Release-9f5795d/TypeErasureMacro.xcframework.zip",
            checksum: "24466140adf46741d004b7a648e09fe488d329a63b6f7c9fce152988a7d080b0"
        ),
        .executableTarget(
            name: "TypeErasureMacroClient",
            dependencies: ["TypeErasureMacro_Aggregation"],
            path: "Executables/TypeErasureMacroClient"
        )
    ]
)