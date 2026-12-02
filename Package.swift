// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "Dictator",
    platforms: [.macOS(.v10_15)],
    targets: [
        .target(name: "Dictator", path: "Sources/Dictator")
    ]
)
