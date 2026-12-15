// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "Sightings",
    defaultLocalization: "en",
    platforms: [.iOS(.v18)],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "Sightings",
            targets: ["Sightings"]
        ),
    ],
    dependencies: [
        .package(path: "../PetCore"),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "Sightings",
            dependencies: [
                .product(name: "PetCore", package: "PetCore"),
            ],
            resources: [.process("Resources")]
        ),
        .testTarget(
            name: "SightingsTests",
            dependencies: ["Sightings"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
