package com.onenative.uikitlazy.screens

import com.onenative.uikitlazy.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class ProfileController  : UIViewController(), UITableViewDataSource {
    lateinit var name: String
    lateinit var table: UITableView
    var header by MadeWhenRead { makeHeader() }
    var footer: UILabel by MadeWhenRead<UILabel> { run {
        val label = UILabel()
        label.text = this.name
        label
    } }
    var rows: MutableList<String> by MadeWhenRead<MutableList<String>> { mutableListOf(name, "Bo") }
    var note by MadeWhenRead { makeNote() }
    var visits: Int by MadeWhenRead<Int> { rows.count() }
    var width by MadeWhenRead { view.bounds.width }
    var level: Int by MadeWhenRead<Int>(didSetFrom = { levelDidSet(it) }) { rows.count() }
    private fun levelDidSet(oldValue: Int) {
        title = "${oldValue} ${level}"
    }
    override fun viewDidLoad() {
        super.viewDidLoad()
        name = "Ann"
        table = UITableView(frame = view.bounds)
        table.dataSource = this
        table.tableHeaderView = header
        table.tableFooterView = footer
        view.addSubview(table)
        rows.add("Cy")
        visits += 1
        level = visits
        print(width)
        navigationItem.rightBarButtonItem = UIBarButtonItem(title = "Next", style = UIBarButtonItem.Style.plain, target = this, action = senderAction() { sender -> this.next(sender.asSender()) })
    }
    fun next(sender: UIBarButtonItem) {
        val other = ProfileController()
        other.note = "given"
        navigationController?.pushViewController(other, animated = true)
    }
    fun makeHeader(): UILabel {
        val label = UILabel()
        label.text = name
        return label
    }
    fun makeNote(): String {
        return "of ${name!!}"
    }
    override fun tableViewNumberOfRowsInSection(tableView: UITableView, section: Int): Int {
        return rows.count()
    }
    override fun tableViewCellForRowAt(tableView: UITableView, indexPath: IndexPath): UITableViewCell {
        val cell = UITableViewCell(style = UITableViewCell.CellStyle.default, reuseIdentifier = null)
        cell.textLabel?.text = rows[indexPath.row] + note
        return cell
    }
}

