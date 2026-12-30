// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillBulukenAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "BulukenAdapter", targets: ["BulukenAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC.git", exact: "5.12.4"),
        .package(url: "https://github.com/BLKGit-SPM/AdProfSDK.git", exact: "2.3.0"),
        .package(url: "https://github.com/BLKGit-SPM/BLKDeviceTool.git", exact: "1.0.2")
    ],
    targets: [
        .binaryTarget(name: "WindMillBulukenAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/9feb5b2de0a27cda1a68fc79ef10b7902d6f18ed6c3d16af708a361b31b57776/WindMillBulukenAdapter.xcframework.zip", checksum: "9feb5b2de0a27cda1a68fc79ef10b7902d6f18ed6c3d16af708a361b31b57776"),
        .target(name: "BulukenAdapterSupport", dependencies: [
            .target(name: "WindMillBulukenAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc"),
            .product(name: "AdProfSDK", package: "adprofsdk"),
            .product(name: "BLKDeviceTool", package: "blkdevicetool")
        ])
    ]
)
