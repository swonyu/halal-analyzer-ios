# Halal Analyzer

Paste an ingredient list into this SwiftUI app for iPhone and iPad and tap **Analyze**. Each match comes with a reason. The app keeps the text in memory and uses no account, network or external database.

Try `gelatin, gelatine, E-471`. You get **Needs Review** with two matches. The [local rules](Core/IngredientAnalyzer.swift) group both spellings of gelatin together. The [tests](Tests/IngredientAnalyzerTests.swift) show why `E-471` matches and `E4710` does not.

Original app by GitHub user `swonyu`.

## How it works

The matcher treats spaces and punctuation as separators and ignores case and accents. It checks seven groups of English terms and additive codes. Each group appears once, even if several words match.

1. Tap the sample **Ethanol, vanilla extract, color E120**. The heading reads **Flagged terms found**. All three matches stay visible, including the two marked for review in the rules.
2. Remove `Ethanol,` from the field. The [view](App/ContentView.swift) hides the result while the text differs from the last input. Tap **Analyze** again to see **Needs Review** and the two remaining matches.
3. Replace the text with `chamomile` and tap **Analyze**. The result reads **No listed terms matched** because `ham` is part of a longer word. **Clear** resets the field and result.

The rules can miss other spellings and languages. They also flag `alcohol free` because they do not interpret negation. These results describe words on a label. They cannot establish composition, processing method or certification.

## Run locally

Open [HalalAnalyzer.xcodeproj](HalalAnalyzer.xcodeproj) in Xcode. Select the `HalalAnalyzer` scheme, choose an iOS 26.5 or newer simulator and press **Run**. For a device build, use your own team and a unique bundle identifier. The project is included. Run `xcodegen generate` only to regenerate it from [project.yml](project.yml).

If you only want to check the rules, run this from the repository root with Swift 6 on macOS 14 or later.

```sh
swift test
```

Expect the sample, word boundary, duplicate and empty input tests to pass. The [Swift package](Package.swift) builds the matcher by itself. If you see no app scheme, open the Xcode project instead of the package.
