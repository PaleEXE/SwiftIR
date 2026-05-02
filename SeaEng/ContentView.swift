import SwiftUI
import UniformTypeIdentifiers

struct ContentView: View {
    @State private var query = ""
    @State private var folderPath = ""
    @State private var isPickingFolder = false
    @State private var results: [(String, Double)] = []
    @State private var index = InvertedIndex()
    
    func indexFolder(url: URL) {
        do {
            let files = try FileManager.default.contentsOfDirectory(
                at: url,
                includingPropertiesForKeys: nil
            )
            
            for fileURL in files where fileURL.pathExtension == "txt" {
                let content = try String(contentsOf: fileURL, encoding: .utf8)
                index.add_doc(doc_name: fileURL.lastPathComponent, content: content)
            }
            
        } catch {
            print("Error: \(error)")
        }
    }

    var body: some View {
        VStack {
            TextField("Select folder...", text: $folderPath)
                .textFieldStyle(.roundedBorder)
                .padding()
            
            Button("Select Folder & Index") {
                isPickingFolder = true
            }
            .fileImporter(
                isPresented: $isPickingFolder,
                allowedContentTypes: [.folder],
                allowsMultipleSelection: false
            ) { result in
                switch result {
                case .success(let urls):
                    if let folderURL = urls.first {
                        indexFolder(url: folderURL)
                    }
                case .failure(let error):
                    print(error)
                }
            }
            
            TextField("Enter search...", text: $query)
                .textFieldStyle(.roundedBorder)
                .padding()
                .onChange(of: query) { _, newValue in
                    results = index.search(query: newValue)
                }


            List(results, id: \.0) { item in
                VStack(alignment: .leading) {
                    Text(item.0)
                        .font(.headline)
                    Text("Score: \(item.1)")
                        .font(.subheadline)
                }
            }
        }
    }
}
