// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "apptrace_flutter_plugin",
    platforms: [.iOS(.v13)],
    products: [.library(name: "apptrace-flutter-plugin", targets: ["apptrace_flutter_plugin"])],
    dependencies: [.package(name: "FlutterFramework", path: "../FlutterFramework")],
    targets: [
        .target(
            name: "apptrace_flutter_plugin",
            dependencies: [
                "ApptraceSDK",
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ],
            resources: [.process("PrivacyInfo.xcprivacy")]
        ),
        .binaryTarget(name: "ApptraceSDK", path: "ApptraceSDK.xcframework")
    ]
)
