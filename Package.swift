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
            url: "https://github.com/Buoy-gg/Buoy-Swift/releases/download/0.1.23/Buoy-0.1.23.xcframework.zip",
            checksum: "1d9f30b0cf6773eca9a2ecd182acb340e504f910a05a640ee6f618c588272cc1"
        ),
    ]
)
