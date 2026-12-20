// swift-tools-version: 5.9
// Buoy for native iOS, distributed as a signed binary framework.
import PackageDescription

let package = Package(
    name: "Buoy",
    platforms: [.iOS(.v16)],
    products: [
        .library(name: "Buoy", targets: ["Buoy"]),
    ],
    targets: [
        .binaryTarget(
            name: "Buoy",
            url: "https://github.com/Buoy-gg/Buoy-Swift/releases/download/0.1.20/Buoy-0.1.20.xcframework.zip",
            checksum: "d913a2f2d03bb2bfa1e9101aa8835608d952896a5188a82a0679ef49d06a4c8b"
        ),
    ]
)
