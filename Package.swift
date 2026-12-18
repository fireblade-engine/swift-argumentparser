// swift-tools-version: 6.2
import PackageDescription

// Build settings of upstream swift-argument-parser's manifest.
let argumentParserSettings: [SwiftSetting] = [.treatAllWarnings(as: .warning)]

let package = Package(
    name: "swift-argumentparser",
    products: [
        .library(name: "ArgumentParser", targets: ["ArgumentParser"]),
        // Only for the Windows development build, where a DLL exports a module's symbols only through a dynamic product
        // of the module's own package. Every other build uses `ArgumentParser`.
        .library(name: "ArgumentParserDynamic", type: .dynamic, targets: ["ArgumentParser"])
    ],
    targets: [
        .target(
            name: "ArgumentParserToolInfo",
            path: "Vendor/swift-argument-parser/Sources/ArgumentParserToolInfo",
            exclude: ["CMakeLists.txt"],
            swiftSettings: argumentParserSettings
        ),
        .target(
            name: "ArgumentParser",
            dependencies: ["ArgumentParserToolInfo"],
            path: "Vendor/swift-argument-parser/Sources/ArgumentParser",
            exclude: ["CMakeLists.txt"],
            swiftSettings: argumentParserSettings
        ),
        .testTarget(name: "ArgumentParserSmokeTests", dependencies: ["ArgumentParser"])
    ]
)
