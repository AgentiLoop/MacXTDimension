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
        .package(url: "https://github.com/AgentiLoop/i860Xp.git", revision: "b95b2fa5ce7b9afb639c3eb7fbaa152f3131064f"),
        .package(url: "https://github.com/AgentiLoop/MacXTChips.git", revision: "310a54cb5dced4cb7f7de6b69283eeab58f90305"),
        .package(url: "https://github.com/AgentiLoop/MacXTHost.git", revision: "aee4784fbf0fb442227c51620e9cae426d3909d9")
    ],
    targets: [
        .target(name: "NeXTdimension", dependencies: [.product(name: "i860Xp", package: "i860Xp"), .product(name: "Bt463RAMDAC", package: "MacXTChips"), .product(name: "GuestScreen", package: "MacXTHost")], path: "NeXTdimension/Sources/NeXTdimension"),
        .testTarget(name: "NeXTdimensionTests", dependencies: ["NeXTdimension", .product(name: "GuestScreen", package: "MacXTHost")], path: "NeXTdimension/Tests/NeXTdimensionTests")
    ]
)
