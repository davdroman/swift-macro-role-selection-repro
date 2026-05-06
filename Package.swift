// swift-tools-version: 6.0

import CompilerPluginSupport
import PackageDescription

let package = Package(
  name: "MacroRoleSelectionRepro",
  platforms: [
    .macOS(.v14),
  ],
  products: [
    .executable(
      name: "Repro",
      targets: ["Repro"]
    ),
  ],
  dependencies: [
    .package(url: "https://github.com/swiftlang/swift-syntax", "600.0.0"..<"700.0.0"),
  ],
  targets: [
    .target(
      name: "MacroRoleSelectionRepro",
      dependencies: ["MacroRoleSelectionReproMacros"]
    ),
    .macro(
      name: "MacroRoleSelectionReproMacros",
      dependencies: [
        .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
        .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
      ]
    ),
    .executableTarget(
      name: "Repro",
      dependencies: ["MacroRoleSelectionRepro"]
    ),
  ],
  swiftLanguageModes: [.v6]
)
