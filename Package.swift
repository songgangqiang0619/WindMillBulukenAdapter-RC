// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillBulukenAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "BulukenAdapter", targets: ["BulukenAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC-spm.git", exact: "5.12.3"),
        .package(url: "https://github.com/BLKGit-SPM/AdProfSDK.git", exact: "2.3.0"),
        .package(url: "https://github.com/BLKGit-SPM/BLKDeviceTool.git", exact: "1.0.2")
    ],
    targets: [
        .binaryTarget(name: "WindMillBulukenAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/a3baca492d63ca49c53967fae31e53179835fec223ef2818901ecbd026c92e03/WindMillBulukenAdapter.xcframework.zip", checksum: "a3baca492d63ca49c53967fae31e53179835fec223ef2818901ecbd026c92e03"),
        .target(name: "BulukenAdapterSupport", dependencies: [
            .target(name: "WindMillBulukenAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc-spm"),
            .product(name: "AdProfSDK", package: "adprofsdk"),
            .product(name: "BLKDeviceTool", package: "blkdevicetool")
        ])
    ]
)
