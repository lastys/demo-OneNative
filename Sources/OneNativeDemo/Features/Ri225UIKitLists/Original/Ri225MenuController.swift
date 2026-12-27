import UIKit

/// ri-225: the first screen of the run, a table built in code that opens the other three.
class Ri225MenuController: UITableViewController {
    private let names = ["Fruit", "Pages", "Grid"]

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "ri-225"
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return names.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.textLabel?.text = names[indexPath.row]
        return cell
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        switch indexPath.row {
        case 0:
            navigationController?.pushViewController(Ri225SearchController(), animated: true)
        case 1:
            navigationController?.pushViewController(Ri225PagesController(transitionStyle: .scroll, navigationOrientation: .horizontal), animated: true)
        default:
            navigationController?.pushViewController(Ri225GridController(), animated: true)
        }
    }
}
