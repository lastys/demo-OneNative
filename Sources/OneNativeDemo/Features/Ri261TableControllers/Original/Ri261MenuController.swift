import UIKit

class Ri261MenuController: UITableViewController {
    private let names = ["Counter", "Fruit", "Form", "Pages", "Welcome", "Grid"]

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Menu"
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
            navigationController?.pushViewController(Ri261CounterController(), animated: true)
        case 1:
            navigationController?.pushViewController(Ri261SearchController(), animated: true)
        case 2:
            navigationController?.pushViewController(Ri261FormController(), animated: true)
        case 3:
            navigationController?.pushViewController(Ri261PagesController(transitionStyle: .scroll, navigationOrientation: .horizontal), animated: true)
        case 4:
            navigationController?.pushViewController(Ri261WelcomeController(), animated: true)
        default:
            navigationController?.pushViewController(Ri261GridController(), animated: true)
        }
    }
}
