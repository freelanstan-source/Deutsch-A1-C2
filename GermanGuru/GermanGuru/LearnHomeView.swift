import SwiftUI

struct LearnHomeView: View {
    @EnvironmentObject private var dataStore: AppDataStore

    var body: some View {
        NavigationStack {
            List {
                ForEach(dataStore.levels) { level in
                    Section(level.title) {
                        ForEach(level.topics) { topic in
                            NavigationLink(value: topic) {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(topic.title)
                                        .font(.headline)
                                    Text("Слів: \(topic.vocabulary.count)  ·  Прикладів: \(topic.examples.count)")
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Німецька з нуля")
            .navigationDestination(for: Topic.self) { topic in
                TopicDetailView(topic: topic)
            }
        }
    }
}

struct TopicDetailView: View {
    let topic: Topic

    var body: some View {
        List {
            Section("Словник") {
                ForEach(topic.vocabulary) { entry in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(entry.de)
                                .font(.headline)
                            Text(entry.uk)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                        Text(entry.partOfSpeech)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }

            if !topic.examples.isEmpty {
                Section("Приклади") {
                    ForEach(topic.examples, id: \.self) { line in
                        Text(line)
                    }
                }
            }

            Section {
                NavigationLink("Флеш-картки") {
                    FlashcardExerciseView(items: topic.vocabulary)
                }
                NavigationLink("Тест: вибір відповіді") {
                    QuizExerciseView(items: topic.vocabulary)
                }
            }
        }
        .navigationTitle(topic.title)
    }
}

