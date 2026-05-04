import Foundation

let separators = CharacterSet(charactersIn: " ,.;?!@#$%?^()'&\"\n\t")

func count(content: String) -> [String: Int] {
    let terms = content.components(separatedBy: separators).filter { !$0.isEmpty }
    var counter: [String: Int] = [:]
    
    for term in terms {
        counter[term.lowercased(), default: 0] += 1
    }
    
    return counter
}

struct PostingPair {
    var doc_id: Int
    var freq: Int

}

class InvertedIndex {
    var docs: [URL] = []
    var posting: [String: [PostingPair]] = [:]
    
    
    func idf(term: String) -> Double {
        let df = posting[term]?.count ?? 0
        if df == 0 { return 0 }
        return log(Double(docs.count) / Double(df))
    }
    
        
    func add_doc(doc_url: URL, content: String) {
        let docID = docs.count
        docs.append(doc_url)
        
        let counter = count(content: content)
        
        for (term, freq) in counter {
            posting[term, default: []].append(
                PostingPair(doc_id: docID, freq: freq)
            )
        }
    }
    
    func search(query: String) -> [(URL, Double)] {
        let query_terms = query
            .components(separatedBy: separators)
            .filter { !$0.isEmpty }
            .map { $0.lowercased() }
        
        var scores = Array(repeating: 0.0, count: docs.count)
        
        for term in query_terms {
            guard let posts = posting[term] else { continue }
            let termIDF = idf(term: term)
            
            for post in posts {
                scores[post.doc_id] += Double(post.freq) * termIDF
            }
        }
        
        return scores.enumerated()
            .filter { $0.element > 0 }
            .sorted { $0.element > $1.element }
            .map { (docs[$0.offset], $0.element) }
    }
    
}
