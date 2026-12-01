// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorPersona",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorPersona",
            targets: ["PersonaPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0"),
        .package(url: "https://github.com/persona-id/inquiry-ios-2.git", exact: "3.11.0")
    ],
    targets: [
        .target(
            name: "PersonaPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor"),
                .product(name: "PersonaInquirySDK2", package: "inquiry-ios-2")
            ],
            path: "ios/Sources/PersonaPlugin"),
        .testTarget(
            name: "PersonaPluginTests",
            dependencies: [
                "PersonaPlugin",
                .product(name: "PersonaInquirySDK2", package: "inquiry-ios-2")
            ],
            path: "ios/Tests/PersonaPluginTests")
    ]
)
