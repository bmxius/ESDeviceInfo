// swift-tools-version: 6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "ESDeviceInfo",
    platforms: [
            .macOS(.v11),
            .iOS(.v14),
            .watchOS(.v7),
            .tvOS(.v13)
        ],
    products: [
        .library(
            name: "ESDeviceInfo",
            targets: ["ESDeviceInfo"]),
    ],
    targets: [
        .target(
            name: "ESDeviceInfo"),

    ]
)
