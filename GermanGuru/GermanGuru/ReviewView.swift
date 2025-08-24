import SwiftUI

struct ReviewView: View {
    @EnvironmentObject private var progress: ProgressStore
    @EnvironmentObject private var dataStore: AppDataStore

    var dueItems: [VocabEntry] {
        let all = dataStore.levels.flatMap { $0.topics }.flatMap { $0.vocabulary }
        return all.filter { progress.isDue(id: $0.id) }
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Text("До повторення сьогодні: \(dueItems.count)")
                    .font(.title2)
                if dueItems.isEmpty {
                    Text("Все вивчено! Поверніться сюди пізніше.")
                        .foregroundStyle(.secondary)
                } else {
                    NavigationLink("Почати повторення") {
                        FlashcardExerciseView(items: dueItems)
                    }
                    .buttonStyle(.borderedProminent)
                }
                Spacer()
            }
            .padding()
            .navigationTitle("Повторення")
        }
    }
}

