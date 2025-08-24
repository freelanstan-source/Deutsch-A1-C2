import SwiftUI

struct RootView: View {
    var body: some View {
        TabView {
            LearnHomeView()
                .tabItem { Label("Вчитися", systemImage: "book.fill") }

            ReviewView()
                .tabItem { Label("Повтор", systemImage: "arrow.triangle.2.circlepath") }

            ProgressViewScreen()
                .tabItem { Label("Прогрес", systemImage: "chart.bar.fill") }

            SettingsViewScreen()
                .tabItem { Label("Налашт.", systemImage: "gear") }
        }
    }
}

struct RootView_Previews: PreviewProvider {
    static var previews: some View {
        RootView()
            .environmentObject(AppDataStore())
            .environmentObject(ProgressStore())
    }
}

