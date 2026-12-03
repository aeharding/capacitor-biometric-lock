// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorBiometricLock",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapacitorBiometricLock",
            targets: ["BiometricLockPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "BiometricLockPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/BiometricLockPlugin"),
        .testTarget(
            name: "BiometricLockPluginTests",
            dependencies: ["BiometricLockPlugin"],
            path: "ios/Tests/BiometricLockPluginTests")
    ]
)