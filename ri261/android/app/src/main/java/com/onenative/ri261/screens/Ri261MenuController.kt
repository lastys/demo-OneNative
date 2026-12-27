package com.onenative.ri261.screens

import com.onenative.ri261.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class Ri261MenuController(style: UITableView.Style = UITableView.Style.plain) : UITableViewController(style = style) {
    val names = listOf("Counter", "Fruit", "Form", "Pages", "Welcome", "Grid")
    init { }
    override fun viewDidLoad() {
        super.viewDidLoad()
        title = "Menu"
        tableView.register(UITableViewCell::class, forCellReuseIdentifier = "cell")
    }
    override fun tableViewNumberOfRowsInSection(tableView: UITableView, section: Int): Int {
        return names.count()
    }
    override fun tableViewCellForRowAt(tableView: UITableView, indexPath: IndexPath): UITableViewCell {
        val cell = tableView.dequeueReusableCell(withIdentifier = "cell", indexPath)
        cell.textLabel?.text = names[indexPath.row]
        return cell
    }
    override fun tableViewDidSelectRowAt(tableView: UITableView, indexPath: IndexPath) {
        when (indexPath.row) {
            0 -> {
                navigationController?.pushViewController(Ri261CounterController(), animated = true)
            }
            1 -> {
                navigationController?.pushViewController(Ri261SearchController(), animated = true)
            }
            2 -> {
                navigationController?.pushViewController(Ri261FormController(), animated = true)
            }
            3 -> {
                navigationController?.pushViewController(Ri261PagesController(transitionStyle = UIPageViewController.TransitionStyle.scroll, navigationOrientation = UIPageViewController.NavigationOrientation.horizontal), animated = true)
            }
            4 -> {
                navigationController?.pushViewController(Ri261WelcomeController(), animated = true)
            }
            else -> {
                navigationController?.pushViewController(Ri261GridController(), animated = true)
            }
        }
    }
}

