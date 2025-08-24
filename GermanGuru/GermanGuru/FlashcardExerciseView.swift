import SwiftUI

struct FlashcardExerciseView: View {
    let items: [VocabEntry]
    @EnvironmentObject private var progress: ProgressStore

    @State private var index: Int = 0
    @State private var showTranslation: Bool = false

    var body: some View {
        VStack(spacing: 20) {
            if items.isEmpty {
                Text("Немає елементів")
                    .foregroundStyle(.secondary)
            } else {
                Text("\(index + 1) / \(items.count)")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                let entry = items[index]
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(.secondarySystemBackground))
                    .overlay(
                        VStack(spacing: 12) {
                            Text(entry.de)
                                .font(.largeTitle.weight(.semibold))
                            if showTranslation {
                                Text(entry.uk)
                                    .font(.title3)
                                    .foregroundStyle(.secondary)
                                Text(entry.partOfSpeech)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        }.padding()
                    )
                    .frame(maxWidth: .infinity, maxHeight: 260)
                    .onTapGesture { withAnimation { showTranslation.toggle() } }

                HStack(spacing: 16) {
                    Button("Не пам'ятаю") {
                        mark(correct: false)
                    }
                    .buttonStyle(.bordered)

                    Button("Знаю") {
                        mark(correct: true)
                    }
                    .buttonStyle(.borderedProminent)
                }
            }
            Spacer()
        }
        .padding()
        .navigationTitle("Флеш-картки")
    }

    private func mark(correct: Bool) {
        guard !items.isEmpty else { return }
        let entry = items[index]
        progress.markResult(id: entry.id, correct: correct)
        showTranslation = false
        if index < items.count - 1 { index += 1 } else { index = 0 }
    }
}

