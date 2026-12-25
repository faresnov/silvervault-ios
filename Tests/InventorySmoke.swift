import Foundation
@main struct InventorySmoke {
    static func main() throws {
        let lot = MetalLot(name: "Fictional example", grossOz: 2, purity: 0.999)
        let summary = try Inventory.summarize([lot], price: 25)
        precondition(abs(summary.fineOz - 1.998) < 0.0000001)
        precondition(abs(summary.referenceValue - 49.95) < 0.0000001)
        precondition((try? Inventory.summarize([lot], price: -1)) == nil)
        precondition((try? Inventory.fineOunces([lot, lot])) == nil)
        precondition((try? Inventory.fineOunces([MetalLot(name: "demo", grossOz: 1, purity: 1.2)])) == nil)
        let exported = try Inventory.encode([lot], price: 25)
        let decoded = try JSONDecoder().decode(InventoryExport.self, from: Data(exported.utf8))
        precondition(decoded.lots.count == 1)
        print("Inventory model smoke tests passed")
    }
}
