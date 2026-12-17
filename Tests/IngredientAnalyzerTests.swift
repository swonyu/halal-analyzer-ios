import XCTest
@testable import IngredientScreening

final class IngredientAnalyzerTests: XCTestCase {
    func testSamples() {
        XCTAssertEqual(IngredientAnalyzer.analyze("Gelatin, sugar, natural flavors").status, .review)
        XCTAssertEqual(IngredientAnalyzer.analyze("Water, dates, citric acid").title, "No listed terms matched")
        let flagged = IngredientAnalyzer.analyze("Ethanol, vanilla extract, color E120")
        XCTAssertEqual(flagged.status, .haram)
        XCTAssertEqual(flagged.matches.count, 3)
    }

    func testSubstringDoesNotFlagUnrelatedWords() {
        XCTAssertTrue(IngredientAnalyzer.analyze("chamomile, breadcrumbs, monosodium glutamate").matches.isEmpty)
        XCTAssertEqual(IngredientAnalyzer.analyze("E1200, E4710").matches.count, 0)
    }

    func testPunctuationCaseAndDuplicateWords() {
        XCTAssertEqual(IngredientAnalyzer.analyze("PORK/gelatin; HAM").matches.count, 2)
        XCTAssertEqual(IngredientAnalyzer.analyze("E-471, E 120, enzymes").matches.count, 3)
        XCTAssertEqual(IngredientAnalyzer.analyze("Gelatin, gelatine, GELATIN").matches.count, 1)
        XCTAssertEqual(IngredientAnalyzer.analyze("vanilla  extract").status, .review)
    }

    func testNoMatchIsNeverCertification() {
        XCTAssertEqual(IngredientAnalyzer.analyze("").title, "No listed terms matched")
        XCTAssertTrue(IngredientAnalyzer.analyze("water").summary.contains("limited"))
    }
}
