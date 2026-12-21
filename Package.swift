// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "Lueur",
    platforms: [.macOS(.v15)],
    targets: [
        // Logique pure (géométrie, proximité, lecture du JSON), testable sans interface.
        .target(name: "LueurCoeur"),
        // L'application : tout y vit sur le fil principal par défaut.
        .executableTarget(
            name: "Lueur",
            dependencies: ["LueurCoeur"],
            swiftSettings: [.defaultIsolation(MainActor.self)]
        ),
        .testTarget(name: "LueurCoeurTests", dependencies: ["LueurCoeur"]),
    ],
    swiftLanguageModes: [.v6]
)
