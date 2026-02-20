// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "ButteryDragAndDrop",
    platforms: [.macOS(.v14), .iOS(.v17)],
    products: [
        .library(
            name: "ButteryDragAndDrop",
            targets: ["ButteryDragAndDrop"]
        ),
    ],
    targets: [
        .target(name: "ButteryDragAndDrop"),
        .testTarget(
            name: "ButteryDragAndDropTests",
            dependencies: ["ButteryDragAndDrop"]
        ),
    ]
)
