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
            url: "https://github.com/Buoy-gg/Buoy-Swift/releases/download/0.1.19/Buoy-0.1.19.xcframework.zip",
            checksum: "0aeb6457f74ef9357db11197f99550762b6de899479545d585239a1f50c36d39"
        ),
    ]
)
