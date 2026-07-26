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
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "AppLogger",
            // 이건 임시로만 써야 할 듯 (디버그, 릴리즈 상관없이 다 나옴)
            /*
            swiftSettings: [
                .define("SANDBOX")
            ]
             */
        ),
    ]
)
