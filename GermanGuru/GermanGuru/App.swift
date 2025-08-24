import SwiftUI

@main
struct GermanGuruApp: App {
    @StateObject private var dataStore = AppDataStore()
    @StateObject private var progressStore = ProgressStore()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(dataStore)
                .environmentObject(progressStore)
        }
    }
}

