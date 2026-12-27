package com.onenative.ri261.screens

import com.onenative.ri261.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class Ri261FormController(style: UITableView.Style = UITableView.Style.plain) : UITableViewController(style = style), UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    val field = UITextField()
    val photoView = UIImageView()
    init { }
    override fun viewDidLoad() {
        super.viewDidLoad()
        title = "Form"
        field.placeholder = "Name"
        field.delegate = this
        tableView.register(UITableViewCell::class, forCellReuseIdentifier = "cell")
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem = UIBarButtonItem.SystemItem.camera, target = this, action = { this.pick() })
        refreshControl = UIRefreshControl()
        refreshControl?.addTarget(this, action = { this.refresh() }, `for` = UIControl.Event.valueChanged)
    }
    override fun tableViewNumberOfRowsInSection(tableView: UITableView, section: Int): Int {
        return 2
    }
    override fun tableViewCellForRowAt(tableView: UITableView, indexPath: IndexPath): UITableViewCell {
        val cell = tableView.dequeueReusableCell(withIdentifier = "cell", `for` = indexPath)
        val content: UIView = if (indexPath.row == 0) field else photoView
        content.translatesAutoresizingMaskIntoConstraints = false
        cell.contentView.addSubview(content)
        NSLayoutConstraint.activate(listOf(content.topAnchor.constraint(equalTo = cell.contentView.topAnchor, constant = 8), content.bottomAnchor.constraint(equalTo = cell.contentView.bottomAnchor, constant = -8), content.leadingAnchor.constraint(equalTo = cell.contentView.leadingAnchor, constant = 16), content.trailingAnchor.constraint(equalTo = cell.contentView.trailingAnchor, constant = -16)))
        return cell
    }
    override fun tableViewTrailingSwipeActionsConfigurationForRowAt(tableView: UITableView, indexPath: IndexPath): UISwipeActionsConfiguration? {
        val clear = UIContextualAction(style = UIContextualAction.Style.destructive, title = "Clear") { _, _, done ->
            this.field.text = null
            done(true)
        }
        return UISwipeActionsConfiguration(actions = listOf(clear))
    }
    fun refresh() {
        URLSession.shared.dataTask(with = urlOrNull("https://example.com/names.json")!!) { data, _, _ ->
            if (data == null) {
                return@dataTask
            }
            val names = runCatching { JSONDecoder().decode<List<String>>(data) }.getOrNull()
            if (names == null) {
                return@dataTask
            }
            DispatchQueue.main.async() { untilNotTranslated {
                this.title = names.firstOrNull()
                this.refreshControl?.endRefreshing()
            } }
        }.resume()
    }
    fun pick() {
        val picker = UIImagePickerController()
        picker.sourceType = UIImagePickerController.SourceType.photoLibrary
        picker.delegate = this
        present(picker, animated = true)
    }
    override fun imagePickerControllerDidFinishPickingMediaWithInfo(picker: UIImagePickerController, info: Map<UIImagePickerController.InfoKey, Any>) {
        photoView.image = info[UIImagePickerController.InfoKey.originalImage] as? UIImage
        picker.dismiss(animated = true)
    }
    fun textFieldShouldReturn(textField: UITextField): Boolean {
        textField.resignFirstResponder()
        return true
    }
}

