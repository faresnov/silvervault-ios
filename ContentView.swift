import SwiftUI
import Foundation

struct ContentView: View {
    @AppStorage("silvervault.lots") private var stored = Data()
    @AppStorage("silvervault.referencePrice") private var price = 0.0
    @State private var lots: [MetalLot] = []
    @State private var name = ""
    @State private var gross = ""
    @State private var purity = "0.999"
    @State private var problem = ""
    @State private var loaded = false
    private var fine: Double { (try? Inventory.fineOunces(lots)) ?? 0 }
    private var summary: InventorySummary? { try? Inventory.summarize(lots, price: price) }
    private var exportText: String? { guard loaded else { return nil }; return try? Inventory.encode(lots, price: price) }
    var body: some View {
        NavigationStack {
            List {
                Section("Inventory summary") {
                    LabeledContent("Fine troy ounces", value: fine.formatted(.number.precision(.fractionLength(3))))
                    LabeledContent("Reference value", value: summary?.referenceValue.formatted(.currency(code: "USD")) ?? "Invalid price")
                    TextField("USD / fine troy ounce", value: $price, format: .number)
                        .keyboardType(.decimalPad)
                    Text("Manual reference price — not a live quote").font(.caption).foregroundStyle(.secondary)
                    if let exportText { ShareLink(item: exportText) { Label("Share inventory JSON", systemImage: "square.and.arrow.up") } }
                }
                Section("Add silver lot") {
                    TextField("Description", text: $name)
                    TextField("Gross weight (troy oz)", text: $gross).keyboardType(.decimalPad)
                    TextField("Purity (0–1)", text: $purity).keyboardType(.decimalPad)
                    Button("Add lot", action: addLot).disabled(!loaded)
                    if !problem.isEmpty { Text(problem).foregroundStyle(.red) }
                }
                Section("Lots") {
                    if lots.isEmpty { Text("No holdings recorded").foregroundStyle(.secondary) }
                    ForEach(lots) { lot in
                        VStack(alignment: .leading) {
                            Text(lot.name).font(.headline)
                            Text("\(lot.fineOz.formatted(.number.precision(.fractionLength(3)))) fine oz").foregroundStyle(.secondary)
                        }
                    }.onDelete { indices in lots.remove(atOffsets: indices); save() }
                }
            }
            .navigationTitle("SilverVault")
            .toolbar { EditButton() }
            .onAppear(perform: restore)
        }
    }
    private func restore() {
        guard !loaded else { return }
        if stored.isEmpty { loaded = true; return }
        do { let decoded = try JSONDecoder().decode([MetalLot].self, from: stored); _ = try Inventory.fineOunces(decoded); lots = decoded; loaded = true }
        catch { problem = "Stored inventory could not be decoded. Existing data was not overwritten." }
    }
    private func addLot() {
        let clean = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !clean.isEmpty, let g = Double(gross), let p = Double(purity),
              g.isFinite, p.isFinite, g > 0, p > 0, p <= 1,
              (fine + g*p).isFinite else { problem = "Enter a description, positive weight and purity between 0 and 1."; return }
        let lot = MetalLot(name: clean, grossOz: g, purity: p)
        guard (try? Inventory.fineOunces(lots + [lot])) != nil else { problem = "Invalid inventory values."; return }
        lots.append(lot)
        save(); name = ""; gross = ""; problem = ""
    }
    private func save() {
        guard loaded else { return }
        do { stored = try JSONEncoder().encode(lots) }
        catch { problem = "Inventory could not be saved." }
    }
}
