// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "Resources",
	defaultLocalization: "de_DE",
	platforms: [
		.iOS(.v18),
	],
    products: [
        .library(
            name: "Resources",
            targets: ["Resources"]
        ),
    ],
    targets: [

        .target(
            name: "Resources"
        ),

    ]
)
