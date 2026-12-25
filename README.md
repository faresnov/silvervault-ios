# SilverVault iOS

**Swift inventory model and iOS source preview.** Native iOS UI has not been built or verified.

[![Automated release](https://github.com/faresnov/silvervault-ios/actions/workflows/release.yml/badge.svg)](https://github.com/faresnov/silvervault-ios/actions/workflows/release.yml) [![Releases](https://img.shields.io/github/v/release/faresnov/silvervault-ios?include_prereleases)](https://github.com/faresnov/silvervault-ios/releases)

## Start here

[Product overview and worked example](https://faresnov.com/software/silvervault-ios) · [Versioned release v0.2.0-preview.1](https://github.com/faresnov/silvervault-ios/releases/tag/v0.2.0-preview.1) · [Technical guide](docs/ENGINEERING_GUIDE.md)

**Documented fictional example:** Fictional gross troy weight: **2 oz** · Purity fraction: **0.999** · Fine troy weight: **1.998 oz** · At fictional $25/fine oz: **$49.95**.

The pure Swift model can be smoke-tested independently. This arithmetic example is neither a quote nor an investment recommendation.

A newly written SwiftUI inventory tracker for precious-metal holdings. Add and remove lots, enter a manual reference price per troy ounce, calculate total fine troy ounces and mark-to-reference value, and store your entries locally in UserDefaults. No accounts, live market feeds, networking, investment signals or seeded personal holdings.

## Build on iPhone/iPad

Requires iOS/iPadOS 16 or later. In Swift Playgrounds create a new App project; replace its App and ContentView Swift files with `SilverVaultApp.swift`, `ContentView.swift` and `Inventory.swift` (remove duplicate app entry points). Alternatively create an iOS SwiftUI App in Xcode and add the three files to the target (exclude Tests/InventorySmoke.swift). Verify build and run on your own device.

**Status:** source-only prototype. The earlier SilverVault iOS archive was not available, and Apple tooling is not available in the current Windows environment; the iOS build has not been verified. Values are user-entered estimates, not recommendations or live quotes.

Built as a personal portfolio project by [Fares Al-Shubeilat](https://faresnov.com). MIT license.

## v0.2.0-preview.1 release

SwiftUI source preview with a separately testable inventory model and explicit JSON export.

- [Source releases](https://github.com/faresnov/silvervault-ios/releases)
- [Engineering tutorial & reference](docs/ENGINEERING_GUIDE.md)
- [Changelog](CHANGELOG.md)
- [Contribution guide](CONTRIBUTING.md)

## Explore related projects

- [SilverVault Pro](https://github.com/faresnov/silvervault-pro) — Desktop source preview and browser inventory calculator

[All ten software projects and worked examples](https://faresnov.com/engineering#catalog) · [Report an issue](https://github.com/faresnov/silvervault-ios/issues) · [Contribution guide](CONTRIBUTING.md). Please use only fictional reproductions when filing issues.

## Cite this software

Al-Shubeilat, F. (2026). *SilverVault iOS* (v0.2.0-preview.1) [Computer software]. [Versioned source release](https://github.com/faresnov/silvervault-ios/releases/tag/v0.2.0-preview.1). Use [CITATION.cff](CITATION.cff) and [ORCID 0009-0005-3147-0691](https://orcid.org/0009-0005-3147-0691) to identify the author and exact version. No DOI is asserted for this release.
