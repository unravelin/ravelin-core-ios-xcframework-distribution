// swift-tools-version:5.5
import PackageDescription
let package = Package(
    name: "RavelinCore",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "RavelinCore",
            targets: ["RavelinCore"])
    ],
    targets: [
        .binaryTarget(
            name: "RavelinCore",
            url: "https://ravelin.mycloudrepo.io/public/repositories/core-ios/release/v3.0.0/RavelinCore.xcframework.zip",
            checksum: "25d962d30f444780daeb6e588d17d15630cc90c00293bff9afa3aeaf7bfd1421")
    ])
