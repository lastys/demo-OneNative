package com.onenative.ri261.screens

import com.onenative.ri261.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class Ri261SearchController  : UIViewController(), UITableViewDataSource, UITableViewDelegate, UISearchResultsUpdating {
    val tableView = UITableView()
    val search = UISearchController(searchResultsController = null)
    var all = listOf("Apple", "Banana")
    var shown: List<String> = emptyList()
    override fun viewDidLoad() {
        super.viewDidLoad()
        title = "Fruit"
        shown = all
        view.addSubview(tableView)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate(listOf(tableView.topAnchor.constraint(equalTo = view.topAnchor), tableView.bottomAnchor.constraint(equalTo = view.bottomAnchor), tableView.leadingAnchor.constraint(equalTo = view.leadingAnchor), tableView.trailingAnchor.constraint(equalTo = view.trailingAnchor)))
        tableView.register(UITableViewCell::class, forCellReuseIdentifier = "cell")
        tableView.dataSource = this
        tableView.delegate = this
        search.searchResultsUpdater = this
        navigationItem.searchController = search
    }
    override fun tableViewNumberOfRowsInSection(tableView: UITableView, section: Int): Int {
        return shown.count()
    }
    override fun tableViewCellForRowAt(tableView: UITableView, indexPath: IndexPath): UITableViewCell {
        val cell = tableView.dequeueReusableCell(withIdentifier = "cell", indexPath)
        cell.textLabel?.text = shown[indexPath.row]
        return cell
    }
    override fun tableViewDidSelectRowAt(tableView: UITableView, indexPath: IndexPath) {
        val detail = Ri261DetailController(name = shown[indexPath.row])
        navigationController?.pushViewController(detail, animated = true)
    }
    override fun updateSearchResults(`for`: UISearchController) {
        val searchController = `for`
        val text = searchController.searchBar.text ?: ""
        shown = if (text.isEmpty()) all else all.filter { it.contains(text) }
                tableView.reloadData()
    }
}

