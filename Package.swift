// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "AtrooCapacitorPassToWallet",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "AtrooCapacitorPassToWallet",
            targets: ["CapacitorPassToWalletPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "CapacitorPassToWalletPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Plugin",
            exclude: ["Info.plist", "sample.pkpass"]),
        .testTarget(
            name: "CapacitorPassToWalletPluginTests",
            dependencies: ["CapacitorPassToWalletPlugin"],
            path: "ios/PluginTests",
            exclude: ["Info.plist"])
    ]
)
