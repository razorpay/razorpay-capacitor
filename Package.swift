// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorRazorpay",
    platforms: [.iOS(.v14)],
    products: [
        .library(
            name: "CapacitorRazorpay",
            targets: ["CheckoutPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor-swift-pm.git", "7.0.0"..<"9.0.0"),
        .package(url: "https://github.com/razorpay/razorpay-pod.git", from: "1.5.0")
    ],
    targets: [
        .target(
            name: "CheckoutPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor-swift-pm"),
                .product(name: "Cordova", package: "capacitor-swift-pm"),
                .product(name: "RazorpayCheckout", package: "razorpay-pod")
            ],
            path: "ios/Sources/CheckoutPlugin"),
        .testTarget(
            name: "CheckoutPluginTests",
            dependencies: ["CheckoutPlugin"],
            path: "ios/Tests/CheckoutPluginTests")
    ]
)
