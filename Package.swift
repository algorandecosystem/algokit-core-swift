// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
  name: "AlgoKitUtils",
  platforms: [.iOS(.v15), .macOS(.v12), .macCatalyst(.v15)],
  products: [
    .library(name: "AlgoKitTransact", targets: ["AlgoKitTransact"]),
    .library(name: "AlgoKitCrypto", targets: ["AlgoKitCrypto"]),
    .library(name: "AlgoKitComposer", targets: ["AlgoKitComposer"]),
    .library(name: "AlgoKitUtils", targets: ["AlgoKitUtils"]),
  ],
  dependencies: [
    .package(url: "https://github.com/pebble8888/ed25519swift.git", from: "1.2.7")
  ],
  targets: [
    .binaryTarget(
      name: "algokit_transactFFI",
      url: "https://github.com/algorandecosystem/algokit-core-swift/releases/download/v1.0.0-alpha.86/algokit_transact.xcframework.zip",
      checksum: "82b9cbfa1df25571b9a60248afc0453a2eec3b58c7e48255608efec5466055b8"
    ),
    .binaryTarget(
      name: "algokit_cryptoFFI",
      url: "https://github.com/algorandecosystem/algokit-core-swift/releases/download/v1.0.0-alpha.86/algokit_crypto.xcframework.zip",
      checksum: "f64e5764356c0a72fac0fd9e4cbe824baf3588a6d895702d6b0b6c4bcfa3f67e"
    ),
    .binaryTarget(
      name: "algokit_composerFFI",
      url: "https://github.com/algorandecosystem/algokit-core-swift/releases/download/v1.0.0-alpha.86/algokit_composer.xcframework.zip",
      checksum: "b6d67cdf5fba9d39db6d80191f868884b4b13b45a44b6e690824565db2380a69"
    ),

    .target(
      name: "AlgoKitTransactFFI",
      dependencies: ["algokit_transactFFI"],
      path: "Sources/AlgoKitTransactFFI"
    ),
    .target(
      name: "AlgoKitCryptoFFI",
      dependencies: ["algokit_cryptoFFI"],
      path: "Sources/AlgoKitCryptoFFI"
    ),
    .target(
      name: "AlgoKitComposerFFI",
      dependencies: ["algokit_composerFFI"],
      path: "Sources/AlgoKitComposerFFI"
    ),

    .target(
      name: "AlgoKitTransact",
      dependencies: ["AlgoKitTransactFFI"],
      path: "Sources/AlgoKitTransact"
    ),
    .target(
      name: "AlgoKitCrypto",
      dependencies: ["AlgoKitCryptoFFI"],
      path: "Sources/AlgoKitCrypto"
    ),
    .target(
      name: "AlgoKitComposer",
      dependencies: ["AlgoKitComposerFFI"],
      path: "Sources/AlgoKitComposer"
    ),
    .target(
      name: "AlgoKitUtils",
      dependencies: ["AlgoKitTransact", "AlgoKitCrypto", "AlgoKitComposer"],
      path: "Sources/AlgoKitUtils"
    ),

    .testTarget(
      name: "AlgoKitTransactTests",
      dependencies: [
        "AlgoKitTransact",
        "ed25519swift",
      ],
      resources: [
        .process("Resources/test_data.json")
      ]
    ),
    .testTarget(
      name: "AlgoKitCryptoTests",
      dependencies: ["AlgoKitCrypto"]
    ),
  ]
)