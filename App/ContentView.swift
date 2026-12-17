import SwiftUI

struct ContentView: View {
    @State private var ingredientText = ""
    @State private var analysis: AnalysisResult?
    @State private var analyzedInput = ""

    private let samples = [
        "Gelatin, sugar, natural flavors",
        "Water, dates, citric acid",
        "Ethanol, vanilla extract, color E120"
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    header
                    inputSection
                    sampleSection

                    if let analysis, ingredientText == analyzedInput {
                        resultSection(analysis)
                    }
                }
                .padding(20)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Halal Analyzer")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Clear") {
                        ingredientText = ""
                        analysis = nil
                        analyzedInput = ""
                    }
                    .disabled(ingredientText.isEmpty && analysis == nil)
                }
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label("حلال ام حرام؟", systemImage: "checkmark.seal.fill")
                .font(.title.bold())
                .foregroundStyle(.green)

            Text("Paste ingredients or additives to get a quick local screening. Ambiguous items are marked for review.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }

    private var inputSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Ingredients")
                .font(.headline)

            TextEditor(text: $ingredientText)
                .accessibilityLabel("Ingredients")
                .frame(minHeight: 150)
                .padding(10)
                .scrollContentBackground(.hidden)
                .background(.background, in: RoundedRectangle(cornerRadius: 8))
                .overlay {
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color(.separator), lineWidth: 0.5)
                }
                .overlay(alignment: .topLeading) {
                    if ingredientText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                        Text("Example: gelatin, whey, E471, vanilla extract...")
                            .foregroundStyle(.tertiary)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 18)
                            .allowsHitTesting(false)
                    }
                }

            Button {
                analyzedInput = ingredientText
                analysis = IngredientAnalyzer.analyze(ingredientText)
            } label: {
                Label("Analyze", systemImage: "magnifyingglass")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .disabled(ingredientText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        }
    }

    private var sampleSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Samples")
                .font(.headline)

            ForEach(samples, id: \.self) { sample in
                Button {
                    ingredientText = sample
                    analyzedInput = sample
                    analysis = IngredientAnalyzer.analyze(sample)
                } label: {
                    HStack {
                        Text(sample)
                            .font(.subheadline)
                            .foregroundStyle(.primary)
                            .multilineTextAlignment(.leading)
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(.secondary)
                    }
                    .padding(12)
                    .background(.background, in: RoundedRectangle(cornerRadius: 8))
                }
                .buttonStyle(.plain)
            }
        }
    }

    private func resultSection(_ result: AnalysisResult) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            Label(result.title, systemImage: result.icon)
                .font(.title3.bold())
                .foregroundStyle(result.color)

            Text(result.summary)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            if !result.matches.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Matched items")
                        .font(.headline)

                    ForEach(result.matches) { match in
                        VStack(alignment: .leading, spacing: 4) {
                            Text(match.name)
                                .font(.subheadline.weight(.semibold))
                            Text(match.reason)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(10)
                        .background(result.color.opacity(0.1), in: RoundedRectangle(cornerRadius: 8))
                    }
                }
            }
        }
        .padding(16)
        .background(.background, in: RoundedRectangle(cornerRadius: 8))
    }
}

private extension AnalysisResult {
    var icon: String {
        switch status {
        case .halal:
            return "checkmark.circle.fill"
        case .review:
            return "questionmark.circle.fill"
        case .haram:
            return "xmark.octagon.fill"
        }
    }

    var color: Color {
        switch status {
        case .halal:
            return .green
        case .review:
            return .orange
        case .haram:
            return .red
        }
    }
}

#Preview {
    ContentView()
}
