// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "QuickRecordButton",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .executable(name: "QuickRecordButton", targets: ["QuickRecordButton"])
    ],
    targets: [
        .executableTarget(
            name: "QuickRecordButton",
            dependencies: [],
            path: "QuickRecordButton",
            sources: ["main.swift", "AppDelegate.swift"]
        )
    ]
)
