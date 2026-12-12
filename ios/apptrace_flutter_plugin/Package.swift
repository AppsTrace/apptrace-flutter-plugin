// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "apptrace_flutter_plugin",
    platforms: [.iOS(.v13)],
    products: [.library(name: "apptrace-flutter-plugin", targets: ["apptrace_flutter_plugin"])],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(url: "https://github.com/AppsTrace/apptrace-ios-sdk.git", .upToNextMinor(from: "1.2.2"))
    ],
    targets: [
        .target(
            name: "apptrace_flutter_plugin",
            dependencies: [
                .product(name: "ApptraceSDK", package: "apptrace-ios-sdk"),
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ],
            resources: [.process("PrivacyInfo.xcprivacy")]
        )
    ]
)
