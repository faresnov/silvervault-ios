import SwiftUI
import Foundation

struct MetalLot: Codable, Identifiable {
    var id = UUID()
    var name: String
    var grossOz: Double
    var purity: Double
    var fineOz: Double { grossOz * purity }
}

struct ContentView: View {
    @AppStorage("silvervault.lots") private var stored = Data()
    @AppStorage("silvervault.referencePrice") private var price = 0.0
    @State private var lots: [MetalLot] = []
    @State private var name = ""
    @State private var gross = ""
    @State private var purity = "0.999"
    @State private var problem = ""
    @State private var loaded = false
    private var fine: Double { lots.reduce(0) { $0 + $1.fineOz } }
    private var total: Double { fine * max(0, price) }
    private var validPrice: Bool { price.isFinite && price >= 0 && total.isFinite }
    var body: some View {
        NavigationStack {
            List {
                Section("Inventory summary") {
                    LabeledContent("Fine troy ounces", value: fine.formatted(.number.precision(.fractionLength(3))))
                    LabeledContent("Reference value", value: validPrice ? total.formatted(.currency(code: "USD")) : "Invalid price")
                    TextField("USD / fine troy ounce", value: $price, format: .number)
                        .keyboardType(.decimalPad)
                    Text("Manual reference price • not a live quote").font(.caption).foregroundStyle(.secondary)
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
        do { lots = try JSONDecoder().decode([MetalLot].self, from: stored); loaded = true }
        catch { problem = "Stored inventory could not be decoded. Existing data was not overwritten." }
    }
    private func addLot() {
        let clean = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !clean.isEmpty, let g = Double(gross), let p = Double(purity),
              g.isFinite, p.isFinite, g > 0, p > 0, p <= 1,
              (fine + g*p).isFinite else { problem = "Enter a description, positive weight and purity between 0 and 1."; return }
        lots.append(MetalLot(name: clean, grossOz: g, purity: p))
        save(); name = ""; gross = ""; problem = ""
    }
    private func save() {
        guard loaded else { return }
        do { stored = try JSONEncoder().encode(lots) }
        catch { problem = "Inventory could not be saved." }
    }
}
