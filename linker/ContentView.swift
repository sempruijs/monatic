import SwiftUI

struct ContentView: View {
    @Binding var document: TextDocument

    var body: some View {
        TextEditor(text: $document.text)
            .font(.body)
            .frame(minWidth: 400, minHeight: 300)
    }
}

#Preview {
    ContentView(document: .constant(TextDocument(text: "Hello, world!")))
}
