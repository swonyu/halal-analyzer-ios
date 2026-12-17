import Foundation

enum IngredientAnalyzer {
    static func analyze(_ text: String) -> AnalysisResult {
        let folded = text.folding(options: [.caseInsensitive, .diacriticInsensitive], locale: Locale(identifier: "en_US_POSIX"))
        let terms = folded.split { !$0.isLetter && !$0.isNumber }
        let normalizedText = " " + terms.joined(separator: " ") + " "
        let matches = rules.filter { rule in
            rule.keywords.contains { normalizedText.contains(" " + $0 + " ") }
        }

        if matches.contains(where: { $0.status == .haram }) {
            return AnalysisResult(
                status: .haram,
                matches: matches,
                summary: "The list contains terms associated with restricted ingredients. Check the source and certification, including any wording around the match."
            )
        }

        if matches.contains(where: { $0.status == .review }) {
            return AnalysisResult(
                status: .review,
                matches: matches,
                summary: "These matches need more information about the ingredient source or processing method."
            )
        }

        return AnalysisResult(
            status: .halal,
            matches: matches,
            summary: "The local list is limited to a few English terms and additive codes. A missing match does not establish halal status."
        )
    }

    private static let rules: [IngredientRule] = [
        IngredientRule(name: "Alcohol / Ethanol", keywords: ["alcohol", "ethanol", "beer", "wine", "rum"], status: .haram, reason: "Intoxicating alcohol is not halal."),
        IngredientRule(name: "Pork", keywords: ["pork", "porcine", "lard", "bacon", "ham"], status: .haram, reason: "Pig-derived ingredients are haram."),
        IngredientRule(name: "Carmine / E120", keywords: ["carmine", "cochineal", "e120", "e 120"], status: .review, reason: "This coloring is debated and may require scholar or certification guidance."),
        IngredientRule(name: "Gelatin", keywords: ["gelatin", "gelatine"], status: .review, reason: "Gelatin can be halal, beef, fish, or pork-derived depending on source."),
        IngredientRule(name: "Mono- and Diglycerides / E471", keywords: ["e471", "e 471", "monoglycerides", "monoglyceride", "diglycerides", "diglyceride"], status: .review, reason: "These emulsifiers can come from plant or animal fat."),
        IngredientRule(name: "Enzymes", keywords: ["enzyme", "enzymes", "rennet"], status: .review, reason: "Enzymes may be microbial, plant-based, or animal-derived."),
        IngredientRule(name: "Vanilla Extract", keywords: ["vanilla extract"], status: .review, reason: "Some extracts use alcohol as a solvent.")
    ]
}

struct IngredientRule: Identifiable, Sendable {
    let id = UUID()
    let name: String
    let keywords: [String]
    let status: AnalysisStatus
    let reason: String
}

struct AnalysisResult {
    let status: AnalysisStatus
    let matches: [IngredientRule]
    let summary: String

    var title: String {
        switch status {
        case .halal:
            return "No listed terms matched"
        case .review:
            return "Needs Review"
        case .haram:
            return "Flagged terms found"
        }
    }

}

enum AnalysisStatus: Equatable, Sendable { case halal, review, haram }
