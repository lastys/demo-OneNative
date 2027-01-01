import UIKit

class ProfileController: UIViewController, UITableViewDataSource {
    private var name: String!
    private var table: UITableView!
    private lazy var header = makeHeader()
    private lazy var footer: UILabel = {
        let label = UILabel()
        label.text = self.name
        return label
    }()
    private lazy var rows: [String] = [name, "Bo"]
    lazy var note = makeNote()
    private lazy var visits: Int = rows.count
    private lazy var width = view.bounds.width
    private lazy var level: Int = rows.count {
        didSet { title = "\(oldValue) \(level)" }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        name = "Ann"
        table = UITableView(frame: view.bounds)
        table.dataSource = self
        table.tableHeaderView = header
        table.tableFooterView = footer
        view.addSubview(table)
        rows.append("Cy")
        visits += 1
        level = visits
        print(width)
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Next", style: .plain, target: self, action: #selector(next(_:)))
    }

    @objc private func next(_ sender: UIBarButtonItem) {
        let other = ProfileController()
        other.note = "given"
        navigationController?.pushViewController(other, animated: true)
    }

    private func makeHeader() -> UILabel {
        let label = UILabel()
        label.text = name
        return label
    }

    private func makeNote() -> String {
        return "of \(name!)"
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return rows.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell(style: UITableViewCell.CellStyle.default, reuseIdentifier: nil)
        cell.textLabel?.text = rows[indexPath.row] + note
        return cell
    }
}
