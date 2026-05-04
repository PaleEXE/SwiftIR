import UIKit

class SearchViewController: UIViewController, UITableViewDataSource {
    
    let searchView = SearchView()
    let index = InvertedIndex()
    
    var results: [(String, Double)] = []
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
