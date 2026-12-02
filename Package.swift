// swift-tools-version:5.7
import PackageDescription

let package = Package(
    name: "IdentifySDK",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "IdentifySDK", targets: ["IdentifySDKWrapper"])
    ],
    dependencies: [
        .package(url: "https://github.com/krzyzanowskim/OpenSSL.git",
                 exact: "3.6.5000"),
        .package(url: "https://github.com/stasel/WebRTC.git",
                 exact: "153.0.0"),
    ],
    targets: [
        .binaryTarget(
            name: "IdentifySDK",
            url: "https://github.com/2sworks/id24.tr-ios-sdk-spm/releases/download/3.3.1/IdentifySDK-3.3.1.xcframework.zip",
            checksum: "cbcefe460fc99cf703164eec19aec5ae6c5a1e22987ca328c44ad4b9f86a5e25"
        ),
        .target(
            name: "IdentifySDKWrapper",
            dependencies: [
                "IdentifySDK",
                .product(name: "OpenSSL", package: "OpenSSL"),
                .product(name: "WebRTC", package: "WebRTC"),
            ],
            path: "Sources"
        )
    ]
)
