import SwiftUI

struct SettingsViewScreen: View {
    @AppStorage("dailyGoal") private var dailyGoal: Int = 20

    var body: some View {
        Form {
            Section("Мета на день") {
                Stepper(value: $dailyGoal, in: 5...100, step: 5) {
                    Text("\(dailyGoal) слів")
                }
            }
            Section("Про додаток") {
                Text("GermanGuru · офлайн навчання від A1 до C2")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .navigationTitle("Налаштування")
    }
}

