import SwiftUI
import UniformTypeIdentifiers

struct SearchView: View {
    @StateObject private var vm = SearchViewModel()
    
    @State private var isPickingFolder = false
    @State private var selectedURL: URL?

    var body: some View {
        VStack {
            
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
                        vm.indexFolder(url: folderURL)
                    }
                case .failure(let error):
                    print(error)
                }
            }

            TextField("Search...", text: $vm.query)
                .textFieldStyle(.roundedBorder)
                .padding()
                .onChange(of: vm.query) { _, _ in
                    vm.search()
                }

            List(vm.results, id: \.0) { item in
                let fileURL = item.0
                
                Button {
                    if fileURL.startAccessingSecurityScopedResource() {
                        selectedURL = fileURL
                    }
                } label: {
                    VStack(alignment: .leading) {
                        Text(fileURL.lastPathComponent)
                            .font(.headline)
                        Text("Score: \(item.1)")
                            .font(.subheadline)
                    }
                }
            }
        }
        .padding()
        
        // 🔥 THIS is what opens the file
        .sheet(item: $selectedURL, onDismiss: {
            selectedURL?.stopAccessingSecurityScopedResource()
        }) { url in
            QuickLookView(url: url)
        }
    }
}

// required for sheet(item:)
extension URL: @retroactive Identifiable {
    public var id: String { absoluteString }
}
