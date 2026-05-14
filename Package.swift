// swift-tools-version:5.3

import PackageDescription

let package = Package(
    name: "Sentry",
    platforms: [
        .iOS(.v11),
        .macOS(.v10_13),
        .tvOS(.v11),
        .watchOS(.v4),
    ],
    products: [
        .library(
            name: "Sentry",
            targets: [
                "Sentry",
                "SentryCppHelper",
            ]
        ),
    ],
    targets: [
        .binaryTarget(
            name: "Sentry",
            url: "https://github.com/getsentry/sentry-cocoa/releases/download/8.58.0/Sentry.xcframework.zip",
            checksum: "d883f19575ab064633237c2c58ee16a1e596c58f5efe1c110f65998bc71b0389"
        ),
        .target(
            name: "SentryCppHelper",
            linkerSettings: [
                .linkedLibrary("c++"),
            ]
        ),
    ],
    cxxLanguageStandard: .cxx14
)
