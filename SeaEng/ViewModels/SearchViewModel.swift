import Foundation
import Combine

class SearchViewModel: ObservableObject {
    @Published var query = ""
    @Published var results: [(URL, Double)] = []
    
    private var index = InvertedIndex()

    func search() {
        results = index.search(query: query)
    }

    func indexFolder(url: URL) {
        do {
            let files = try FileManager.default.contentsOfDirectory(at: url, includingPropertiesForKeys: nil)
            
            for fileURL in files where fileURL.pathExtension == "txt" {
                let content = try String(contentsOf: fileURL, encoding: .utf8)
                index.add_doc(doc_url: fileURL, content: content)
            }
            
        } catch {
            print(error)
        }
    }
}
