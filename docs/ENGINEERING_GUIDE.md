# SilverVault iOS: engineering guide

## 1. Open in Swift Playgrounds / Xcode

Create an iOS/iPadOS 16+ SwiftUI App project. Add SilverVaultApp.swift, ContentView.swift and Inventory.swift to the app target; remove default duplicate App and ContentView. Do not add Tests/InventorySmoke.swift to the application target (it has a separate executable entry point). Set the simulator or device and run. This repo does not provide a signed app or Xcode project, and native UI compilation has not yet been verified.

## 2. Use the fictional example

Enter description "Example lot", gross troy ounces 2, purity 0.999, and arbitrary reference price 25. Expected fine ounces 1.998; arithmetic reference value is $49.95, not a market quote. Holdings remain on the device via AppStorage. Use the share control only if you intentionally want to export inventory JSON; an exported file contains holdings and a manual reference price, so keep it private.

## 3. Model and validation

Inventory.swift is Foundation-only. Each lot validates nonblank description, finite positive gross weight, and purity in (0,1]. Duplicate IDs and aggregate overflow are rejected. Invalid decoded storage is preserved and adding lots is blocked rather than overwriting. Reference price is finite and nonnegative; no networking or trading is implemented.

On a Swift-enabled Mac or Linux system, run:

```sh
swiftc Inventory.swift Tests/InventorySmoke.swift -o inventory-smoke
./inventory-smoke
```

The smoke check validates pure inventory arithmetic and invalid values, not the iOS app UI.

## Privacy and contributions

Use invented examples in issues and pull requests. Do not upload personal, employer, or research records. See CONTRIBUTING.md and LICENSE.
