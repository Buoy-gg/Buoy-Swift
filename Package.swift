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
            url: "https://github.com/Buoy-gg/Buoy-Swift/releases/download/0.1.21/Buoy-0.1.21.xcframework.zip",
            checksum: "f50b0e3fb44faee37e2f700ecad7d4b22a080820be73ca94475e351896cac720"
        ),
    ]
)
