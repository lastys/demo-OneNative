import SwiftUI
import UniformTypeIdentifiers

struct FilesView: View {
    @State private var importing = false
    @State private var exporting = false
    @State private var name = ""

    var body: some View {
        VStack {
            Text(name)
            Button("Import") {
                importing = true
            }
            Button("Export") {
                exporting = true
            }
        }
        .fileImporter(isPresented: $importing, allowedContentTypes: [.plainText]) { result in
            if case .success(let url) = result {
                name = url.lastPathComponent
            }
        }
        .fileExporter(isPresented: $exporting, document: NoteDocument(text: name), contentType: .plainText, defaultFilename: "note") { _ in }
    }
}
