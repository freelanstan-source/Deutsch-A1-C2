import Foundation
import SwiftUI

final class AppDataStore: ObservableObject {
    @Published var levels: [LevelSection] = []

    init() {
        loadSample()
    }

    private func loadSample() {
        // Minimal offline sample with medical vocabulary included
        let a1 = LevelSection(level: .a1, topics: [
            Topic(id: "a1-basic-1", title: "Привітання і побут", vocabulary: [
                VocabEntry(id: "a1-001", de: "Hallo", uk: "Привіт", partOfSpeech: "intj"),
                VocabEntry(id: "a1-002", de: "Danke", uk: "Дякую", partOfSpeech: "adv"),
                VocabEntry(id: "a1-003", de: "Bitte", uk: "Будь ласка", partOfSpeech: "adv")
            ], examples: [
                "Hallo! Wie geht's? — Привіт! Як справи?",
                "Danke! — Дякую!"
            ])
        ])

        let medical = LevelSection(level: .b1, topics: [
            Topic(id: "med-1", title: "Медична лексика: клініка", vocabulary: [
                VocabEntry(id: "m-001", de: "der Arzt", uk: "лікар", partOfSpeech: "noun"),
                VocabEntry(id: "m-002", de: "die Krankenschwester", uk: "медсестра", partOfSpeech: "noun"),
                VocabEntry(id: "m-003", de: "der Blutdruck", uk: "тиск крові", partOfSpeech: "noun"),
                VocabEntry(id: "m-004", de: "die Anamnese", uk: "анамнез", partOfSpeech: "noun"),
                VocabEntry(id: "m-005", de: "die Diagnose", uk: "діагноз", partOfSpeech: "noun")
            ], examples: [
                "Der Arzt misst den Blutdruck.",
                "Die Diagnose ist noch unklar."
            ])
        ])

        let grammarA1 = Topic(id: "g-a1-articles", title: "Артиклі без страшних правил", vocabulary: [], examples: [
            "В німецькій є der/die/das. Думай про них як про маленькі ярлички перед словом.",
            "Поки що запам'ятай разом зі словом: der Arzt, die Schwester, das Haus."
        ])

        let grammar = LevelSection(level: .grammar, topics: [grammarA1])
        self.levels = [a1, medical, grammar]
    }
}

// MARK: - Models

enum Level: String, Codable, CaseIterable, Identifiable {
    case a1, a2, b1, b2, c1, c2, grammar
    var id: String { rawValue }
    var title: String {
        switch self {
        case .a1: return "A1"
        case .a2: return "A2"
        case .b1: return "B1"
        case .b2: return "B2"
        case .c1: return "C1"
        case .c2: return "C2"
        case .grammar: return "Граматика"
        }
    }
}

struct LevelSection: Identifiable, Codable {
    var id: String { level.rawValue }
    let level: Level
    var topics: [Topic]
    var title: String { level.title }
}

struct Topic: Identifiable, Codable, Hashable {
    let id: String
    let title: String
    var vocabulary: [VocabEntry]
    var examples: [String]
}

struct VocabEntry: Identifiable, Codable, Hashable {
    let id: String
    let de: String
    let uk: String
    let partOfSpeech: String
}

