// swift-tools-version: 5.9
// Realm (Obj-C API) готовым xcframework'ом из релиза realm-swift. SPM сам скачивает архив и сверяет checksum.
// Подробности — в README.md.
import PackageDescription

let package = Package(
    name: "Realm",
    platforms: [.iOS(.v12)],
    products: [
        .library(name: "Realm", targets: ["Realm"]),
    ],
    targets: [
        .binaryTarget(
            name: "Realm",
            url: "https://github.com/realm/realm-swift/releases/download/v20.0.6/Realm.spm.zip",
            checksum: "42e51f16748b379d475f8677f2bdefca81b0519ee9c7f6a13ae156ba8c9bff8d"
        ),
    ]
)
