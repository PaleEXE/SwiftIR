import UIKit

class SearchView: UIView {
    let textField = UITextField()
    let button = UIButton(type: .system)
    let tableView = UITableView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }

    private func setup() {
        backgroundColor = .white
        
        textField.placeholder = "Enter search..."
        textField.borderStyle = .roundedRect
        
        button.setTitle("Search", for: .normal)
        
        let stack = UIStackView(arrangedSubviews: [textField, button, tableView])
        stack.axis = .vertical
        stack.spacing = 10
        
        addSubview(stack)
        stack.frame = bounds
        stack.autoresizingMask = [.flexibleWidth, .flexibleHeight]
    }
}
