import SwiftUI

struct GrammarView: View {
    let topic: Topic

    var body: some View {
        List {
            ForEach(topic.examples, id: \.self) { line in
                Text(line)
            }
        }
        .navigationTitle(topic.title)
    }
}

