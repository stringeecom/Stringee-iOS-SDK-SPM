// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "Stringee",
    platforms: [
        .iOS(.v15)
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
            url: "https://github.com/stringeecom/Stringee-iOS-SDK-SPM/releases/download/2.2.0/Stringee.xcframework.zip",
            checksum: "cb5cde217632cd2653e610399520f15835fd1be41afe754e89d6bed752c8fcfa"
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
