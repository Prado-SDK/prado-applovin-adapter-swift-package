// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "PradoApplovinAdapter",
    platforms: [
        .iOS(.v14)
    ],
    products: [
        .library(
            name: "PradoApplovinAdapter",
            targets: ["PradoApplovinAdapterTarget"]
        )
    ],
    dependencies: [
            .package(url: "https://github.com/Prado-SDK/prado-sdk-swift-package.git", from: "11.0.0"),
            .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package.git", "11.4.4"..<"14.0.0")
        ],
    targets: [
        
        .target(
            name: "PradoApplovinAdapterTarget",
            dependencies: [
                .product(name: "PradoSDK", package: "prado-sdk-swift-package"),
                .product(name: "AppLovinSDK", package: "AppLovin-MAX-Swift-Package"),
                "PradoApplovinAdapter"
            ]
        ),
        .binaryTarget(
            name: "PradoApplovinAdapter",
            url: "https://github.com/Prado-SDK/prado-ios-frameworks/raw/refs/heads/main/mediation/applovin/3.0.0/PradoApplovinAdapter.zip",
            checksum: "abae773af20a11703741840d7c82fc30eb785351157dd1f7d48f83f1f075374c"
        )
    ]
)
