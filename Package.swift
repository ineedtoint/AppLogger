// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "AppLogger",
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "AppLogger",
            targets: ["AppLogger"]
        ),
    ],
    traits: [
        .trait(
            name: "Sandbox",
            description: "샌드박스 기능 활성화"
        )
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "AppLogger",
            swiftSettings: [
                .define("SANDBOX", .when(traits: ["Sandbox"]))
            ]
        ),
    ]
)
