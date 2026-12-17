// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "IngredientScreening",
    platforms: [.iOS(.v17), .macOS(.v14)],
    targets: [
        .target(name: "IngredientScreening", path: "Core"),
        .testTarget(name: "IngredientScreeningTests", dependencies: ["IngredientScreening"], path: "Tests")
    ]
)
