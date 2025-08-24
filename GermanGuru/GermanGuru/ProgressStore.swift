import Foundation

final class ProgressStore: ObservableObject {
    @Published private(set) var learnedWordIds: Set<String>
    @Published private(set) var schedule: [String: Date] // wordId -> nextReviewDate
    @Published private(set) var streakDays: Int

    private let userDefaults: UserDefaults

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
        self.learnedWordIds = Set(userDefaults.stringArray(forKey: Keys.learned) ?? [])
        if let raw = userDefaults.dictionary(forKey: Keys.schedule) as? [String: TimeInterval] {
            self.schedule = raw.mapValues { Date(timeIntervalSince1970: $0) }
        } else {
            self.schedule = [:]
        }
        self.streakDays = userDefaults.integer(forKey: Keys.streak)
        updateDueTodayCount()
    }

    @Published private(set) var dueTodayCount: Int = 0

    func isDue(id: String) -> Bool {
        let next = schedule[id] ?? Date.distantPast
        return next <= Date()
    }

    func markResult(id: String, correct: Bool) {
        learnedWordIds.insert(id)
        let currentInterval: TimeInterval
        if correct {
            // Simple Leitner-like growth
            currentInterval = max(12 * 3600, (schedule[id]?.timeIntervalSinceNow ?? 0))
            let nextInterval = currentInterval == 0 ? 12 * 3600 : min(currentInterval * 2, 21 * 24 * 3600)
            schedule[id] = Date().addingTimeInterval(nextInterval)
        } else {
            schedule[id] = Date().addingTimeInterval(6 * 3600)
        }
        persist()
        updateDueTodayCount()
    }

    func reset() {
        learnedWordIds.removeAll()
        schedule.removeAll()
        streakDays = 0
        persist()
        updateDueTodayCount()
    }

    var learnedCount: Int { learnedWordIds.count }

    private func persist() {
        userDefaults.set(Array(learnedWordIds), forKey: Keys.learned)
        let raw = schedule.mapValues { $0.timeIntervalSince1970 }
        userDefaults.set(raw, forKey: Keys.schedule)
        userDefaults.set(streakDays, forKey: Keys.streak)
    }

    private func updateDueTodayCount() {
        let today = Date()
        dueTodayCount = schedule.values.filter { $0 <= today }.count
    }

    private enum Keys {
        static let learned = "learnedWordIds"
        static let schedule = "schedule"
        static let streak = "streakDays"
    }
}

