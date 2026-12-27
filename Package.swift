// swift-tools-version: 6.0
// MacXTDimension: The NeXTdimension NextBus board.
// Each module keeps its own folder (sources, tests, CLEANROOM_SPEC.md, NOTICE.md, LICENSE,
// provenance) and stays a separate target and library product, so it can be moved to another
// parent or split back out by moving its folder and its entries here. See README.md.
import PackageDescription

let package = Package(
    name: "MacXTDimension",
    platforms: [.macOS(.v14)],
    products: [
        .library(name: "NeXTdimension", targets: ["NeXTdimension"])
    ],
    dependencies: [
        .package(url: "https://github.com/AgentiLoop/i860Xp.git", revision: "788b6b523899f8cb688be2bc9571f98e1dad8a4f"),
        .package(url: "https://github.com/AgentiLoop/MacXTChips.git", revision: "fbeb829d8a9b5fd1697080293f1785f07a25deb6"),
        .package(url: "https://github.com/AgentiLoop/MacXTHost.git", revision: "f95149a862475b8bea1664fb6bafc3e6b42b4b70")
    ],
    targets: [
        .target(name: "NeXTdimension", dependencies: [.product(name: "i860Xp", package: "i860Xp"), .product(name: "Bt463RAMDAC", package: "MacXTChips"), .product(name: "GuestScreen", package: "MacXTHost")], path: "NeXTdimension/Sources/NeXTdimension"),
        .testTarget(name: "NeXTdimensionTests", dependencies: ["NeXTdimension", .product(name: "GuestScreen", package: "MacXTHost")], path: "NeXTdimension/Tests/NeXTdimensionTests")
    ]
)
