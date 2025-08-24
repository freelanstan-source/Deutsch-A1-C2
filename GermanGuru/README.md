GermanGuru (SwiftUI, Offline)

Build
- Open `GermanGuru.xcodeproj` in Xcode 15+
- Select a simulator or device
- Run (Cmd+R)

Features
- Levels A1 → C2 + Grammar
- Topics with vocab and examples (includes medical lexicon)
- Flashcards, multiple-choice quiz
- Spaced repetition, offline data

Structure
- `GermanGuru/` sources
- `AppDataStore.swift`, `ProgressStore.swift`, views and exercises

Extending content
- Add topics/words in `AppDataStore.loadSample()` or decode JSON in a `Data/` folder.
