import SwiftUI

struct ContentView: View {
    @Binding var document: TextDocument
    @FocusState private var isEditorFocused: Bool

    var body: some View {
        TextEditor(text: $document.text)
            .font(.body)
            .focused($isEditorFocused)
            .onAppear {
                isEditorFocused = true
            }
    }
}

#Preview {
    ContentView(document: .constant(TextDocument(text: "Hello, world!")))
}
