import SwiftUI

struct ProgressViewScreen: View {
    @EnvironmentObject private var progress: ProgressStore

    var body: some View {
        List {
            Section("Статистика") {
                HStack { Text("Вивчені слова"); Spacer(); Text("\(progress.learnedCount)") }
                HStack { Text("На повторі сьогодні"); Spacer(); Text("\(progress.dueTodayCount)") }
                HStack { Text("Серія днів"); Spacer(); Text("\(progress.streakDays)") }
            }
            Section("Керування") {
                Button("Скинути прогрес") {
                    progress.reset()
                }.tint(.red)
            }
        }
        .navigationTitle("Прогрес")
    }
}

