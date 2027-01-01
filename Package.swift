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
            url: "https://github.com/Buoy-gg/Buoy-Swift/releases/download/0.1.22/Buoy-0.1.22.xcframework.zip",
            checksum: "a85989edd2cb83d9c9aa5e9f9239908b22348355e37da0ba73ff686fdf69f9ab"
        ),
    ]
)
