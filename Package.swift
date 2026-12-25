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
            url: "https://github.com/2sworks/id24.tr-ios-sdk-spm/releases/download/3.3.2-26/IdentifySDK-3.3.2-26.xcframework.zip",
            checksum: "1baea2d358db0ea1157fdeeb0d516fc321fd02b1a7e96194a700ba8101a97af5"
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
