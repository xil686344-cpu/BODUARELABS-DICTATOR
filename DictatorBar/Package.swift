// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "DictatorBar",
    platforms: [.macOS(.v10_15)],
    targets: [
        .target(name: "DictatorBar", path: "Sources/DictatorBar")
    ]
)
