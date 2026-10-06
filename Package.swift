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
            url: "https://github.com/stringeecom/Stringee-iOS-SDK-SPM/releases/download/2.1.1/Stringee.xcframework.zip",
            checksum: "34f495244f9750a152d01dccb13919c2789700e159ad79abaca6bee6a384e8a6"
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
