import SwiftUI

struct QuizExerciseView: View {
    let items: [VocabEntry]
    @EnvironmentObject private var progress: ProgressStore

    @State private var currentIndex: Int = 0
    @State private var shuffledOptions: [VocabEntry] = []
    @State private var selectedId: String? = nil
    @State private var showResult: Bool = false

    var body: some View {
        VStack(spacing: 16) {
            if items.isEmpty {
                Text("Немає питань")
                    .foregroundStyle(.secondary)
            } else {
                let question = items[currentIndex]
                Text("Що означає: \(question.de)?")
                    .font(.title3)
                ForEach(shuffledOptions, id: \.id) { opt in
                    Button {
                        selectedId = opt.id
                        showResult = true
                        let correct = opt.id == question.id
                        progress.markResult(id: question.id, correct: correct)
                    } label: {
                        HStack { Text(opt.uk); Spacer() }
                    }
                    .buttonStyle(.bordered)
                    .tint(tintColor(opt: opt, question: question))
                    .disabled(showResult)
                }
                if showResult {
                    Button("Далі") { next() }
                        .buttonStyle(.borderedProminent)
                }
            }
            Spacer()
        }
        .padding()
        .onAppear { prepareOptions() }
        .navigationTitle("Тест")
    }

    private func tintColor(opt: VocabEntry, question: VocabEntry) -> Color? {
        guard showResult else { return nil }
        if opt.id == question.id { return .green }
        if opt.id == selectedId { return .red }
        return nil
    }

    private func prepareOptions() {
        guard items.count >= 1 else { return }
        let question = items[currentIndex]
        let distractors = items.filter { $0.id != question.id }.shuffled().prefix(3)
        shuffledOptions = ([question] + distractors).shuffled()
        selectedId = nil
        showResult = false
    }

    private func next() {
        if currentIndex < items.count - 1 { currentIndex += 1 } else { currentIndex = 0 }
        prepareOptions()
    }
}

