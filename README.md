# Halal Analyzer

Paste an ingredient list into this SwiftUI app for iPhone and iPad and tap **Analyze**. You can also tap a sample to see the matching terms and the reason each one appears. **Clear** resets the field and the result.

Original app by GitHub user `swonyu`.

## How it works

The [local rules](Core/IngredientAnalyzer.swift) check seven groups of English terms, including additive codes E120 and E471. They ignore case and punctuation, count each group once and show all matches. Changing the text hides the previous result until you run the check again.

Try `gelatin, E-471` to see two ingredients that need a source check. Try `chamomile` to see how the matcher treats a word containing `ham`.

This is a limited keyword screen. It can miss spelling variants, languages and ingredients outside the list. It can also flag a phrase such as “alcohol free” because the rules do not interpret negation. A match alone cannot establish a product’s composition or processing method. Check the packaging, manufacturer and certification before relying on a result.

## Run locally

Open [HalalAnalyzer.xcodeproj](HalalAnalyzer.xcodeproj) in Xcode and choose the `HalalAnalyzer` scheme and an iOS 26.5 or newer simulator. For a device build, select your own team and a unique bundle identifier. The project is included. To regenerate it, run `xcodegen generate` in this directory.

Run `swift test` here on macOS to check the rule engine with synthetic ingredient lists. The app keeps text in memory and uses no network, account or external database.
