// swift-tools-version: 5.9
import PackageDescription
let package = Package(
  name: "BuzzMaxNAdapterPackage",
  platforms: [.iOS(.v15)],
  products: [.library(name: "BuzzMaxNAdapter", targets: ["BuzzMaxNAdapterPackage"])],
  dependencies: [
    .package(url: "https://github.com/Buzzvil/buzzvil-ios-sdk", exact: "6.10.3"),
    .package(url: "https://github.com/Buzzvil/buzz-max-n-ios-sdk", .upToNextMinor(from: "1.0.3"))
  ],
  targets: [
    .binaryTarget(name: "BuzzMaxNAdapter", url: "https://storage.googleapis.com/buzzvil-client-app/bab-ios/BuzzMaxNAdapter/1.0.3/BuzzMaxNAdapter.zip", checksum: "d2dc9ea969b0e06c3f22102cd5279490e9ec524cf588869e7485b69487f6d943"),
    .target(name: "BuzzMaxNAdapterPackage", dependencies: [
      "BuzzMaxNAdapter",
      .product(name: "BuzzvilSDK-WithoutThirdParty", package: "buzzvil-ios-sdk"),
      .product(name: "BuzzMaxN-Rewarded", package: "buzz-max-n-ios-sdk")
    ])
  ]
)
