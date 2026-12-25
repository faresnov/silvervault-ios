import Foundation
struct MetalLot: Codable, Identifiable {
    var id = UUID()
    var name: String
    var grossOz: Double
    var purity: Double
    var fineOz: Double { grossOz * purity }
    var isValid: Bool {
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        grossOz.isFinite && grossOz > 0 && purity.isFinite && purity > 0 && purity <= 1
    }
}
enum InventoryError: Error { case invalidInventory, invalidReferencePrice }
struct InventorySummary: Codable {
    let fineOz: Double
    let referencePrice: Double
    let referenceValue: Double
}
struct InventoryExport: Codable {
    let lots: [MetalLot]
    let summary: InventorySummary
}
enum Inventory {
    static func fineOunces(_ lots: [MetalLot]) throws -> Double {
        guard lots.allSatisfy({ $0.isValid }), Set(lots.map(\.id)).count == lots.count else {
            throw InventoryError.invalidInventory
        }
        let result = lots.reduce(0) { $0 + $1.fineOz }
        guard result.isFinite else { throw InventoryError.invalidInventory }
        return result
    }
    static func summarize(_ lots: [MetalLot], price: Double) throws -> InventorySummary {
        let fine = try fineOunces(lots)
        let value = fine * price
        guard price.isFinite, price >= 0, value.isFinite else { throw InventoryError.invalidReferencePrice }
        return InventorySummary(fineOz: fine, referencePrice: price, referenceValue: value)
    }
    static func encode(_ lots: [MetalLot], price: Double) throws -> String {
        let summary = try summarize(lots, price: price)
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        let data = try encoder.encode(InventoryExport(lots: lots, summary: summary))
        guard let text = String(data: data, encoding: .utf8) else { throw InventoryError.invalidInventory }
        return text
    }
}
