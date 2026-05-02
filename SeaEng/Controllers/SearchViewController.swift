import UIKit

class SearchViewController: UIViewController, UITableViewDataSource {
    
    let searchView = SearchView()
    let index = InvertedIndex()
    
    var results: [(String, Double)] = []

    override func loadView() {
        view = searchView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        searchView.tableView.dataSource = self
        searchView.button.addTarget(self, action: #selector(search), for: .touchUpInside)
        
        // Add sample docs
        index.add_doc(doc_name: "doc1", content: "Swift is fast and powerful")
        index.add_doc(doc_name: "doc2", content: "iOS development with Swift")
    }

    @objc func search() {
        let query = searchView.textField.text ?? ""
        results = index.search(query: query)
        searchView.tableView.reloadData()
    }

    // Table
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        results.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = UITableViewCell(style: .subtitle, reuseIdentifier: nil)
        let result = results[indexPath.row]
        
        cell.textLabel?.text = result.0
        cell.detailTextLabel?.text = "Score: \(result.1)"
        
        return cell
    }
}
