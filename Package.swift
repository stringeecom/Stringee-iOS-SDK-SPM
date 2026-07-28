// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "Stringee",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "Stringee",
            targets: [
                "Stringee",
                "StringeeDependencyBridge"
            ]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/stasel/WebRTC.git",
            exact: "137.0.0"
        )
    ],
    targets: [
        .binaryTarget(
            name: "Stringee",
            url: "https://github.com/stringeecom/Stringee-iOS-SDK-SPM/releases/download/2.1.0/Stringee.xcframework.zip",
            checksum: "e2686d151db0a68e9e4ea1be350ec89dab09de59cf9a1e5646f45988f7dc0c7a"
        ),
        .target(
            name: "StringeeDependencyBridge",
            dependencies: [
                .product(name: "WebRTC", package: "WebRTC")
            ],
            path: "Sources/StringeeDependencyBridge"
        )
    ]
)
