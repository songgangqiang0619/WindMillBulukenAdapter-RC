// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillBulukenAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "BulukenAdapter", targets: ["BulukenAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC-spm.git", exact: "5.12.2"),
        .package(url: "https://github.com/BLKGit-SPM/AdProfSDK.git", exact: "2.3.0"),
        .package(url: "https://github.com/BLKGit-SPM/BLKDeviceTool.git", exact: "1.0.2")
    ],
    targets: [
        .binaryTarget(name: "WindMillBulukenAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/7ae5df769e85a5fcf876b570e9c2f6d938e100b456a5a262263b538e4da8f918/WindMillBulukenAdapter.xcframework.zip", checksum: "7ae5df769e85a5fcf876b570e9c2f6d938e100b456a5a262263b538e4da8f918"),
        .target(name: "BulukenAdapterSupport", dependencies: [
            .target(name: "WindMillBulukenAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc-spm"),
            .product(name: "AdProfSDK", package: "adprofsdk"),
            .product(name: "BLKDeviceTool", package: "blkdevicetool")
        ])
    ]
)
