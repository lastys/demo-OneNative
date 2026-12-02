import UIKit

/// ri-21's list screen (`Ri21Main.storyboard`): a table of prototype cells (`ContactCell`: a name, a role and a disclosure arrow) whose rows open Detail through a segue.
/// Written for the run, unchanged by OneNative.
class Ri21ContactsViewController: UITableViewController {
    let names = ["Ada Lovelace", "Grace Hopper", "Alan Turing"]
    let roles = ["Analyst", "Admiral", "Mathematician"]

    override func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return names.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ContactCell", for: indexPath) as! Ri21ContactCell
        cell.nameLabel.text = names[indexPath.row]
        cell.roleLabel.text = roles[indexPath.row]
        return cell
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showContact", let detail = segue.destination as? Ri21DetailViewController, let row = tableView.indexPathForSelectedRow?.row {
            detail.contactName = names[row]
        }
    }
}

class Ri21ContactCell: UITableViewCell {
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var roleLabel: UILabel!
}
