# SilverVault iOS

A newly written SwiftUI inventory tracker for precious-metal holdings. Add and remove lots, enter a manual reference price per troy ounce, calculate total fine troy ounces and mark-to-reference value, and store your entries locally in UserDefaults. No accounts, live market feeds, networking, investment signals or seeded personal holdings.

## Build on iPhone/iPad

Requires iOS/iPadOS 16 or later. In Swift Playgrounds create a new App project; replace its App and ContentView Swift files with `SilverVaultApp.swift` and `ContentView.swift` (remove duplicate app entry points). Alternatively create an iOS SwiftUI App in Xcode and add the two files to the target. Verify build and run on your own device.

**Status:** source-only prototype. The earlier SilverVault iOS archive was not available, and Apple tooling is not available in the current Windows environment; the iOS build has not been verified. Values are user-entered estimates, not recommendations or live quotes.

Built as a personal portfolio project by [Fares Al-Shubeilat](https://faresnov.com). MIT license.
