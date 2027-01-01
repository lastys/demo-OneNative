package com.onenative.ri347.screens

import com.onenative.ri347.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class DetailViewController  : UIViewController() {
    val detailLabel: UILabel = run {
        val view = UILabel()
        view.text = "Detail"
        view.awakeFromNib()
        view
    }
    val button1: UIButton = run {
        val view = UIButton()
        view.setTitle("Detail", UIControl.State.normal)
        view.awakeFromNib()
        view
    }
    var taps = 0
    override fun viewDidLoad() {
        super.viewDidLoad()
        title = "Detail"
        detailLabel.text = "D${taps}"
    }
    fun detailTapped(sender: UIButton) {
        taps += 1
        detailLabel.text = "D${taps}"
    }
    companion object {
        fun instantiate(): DetailViewController {
            return DetailViewController()
        }
    }
}

class HomeViewController  : UIViewController() {
    val statusLabel: UILabel = run {
        val view = UILabel()
        view.text = "Status"
        view.awakeFromNib()
        view
    }
    val stopField: UITextField = run {
        val view = UITextField()
        view.placeholder = "Stop"
        view.awakeFromNib()
        view
    }
    val goField: UITextField = run {
        val view = UITextField()
        view.placeholder = "Go"
        view.awakeFromNib()
        view
    }
    val button1: UIButton = run {
        val view = UIButton()
        view.setTitle("Before", UIControl.State.normal)
        view.awakeFromNib()
        view
    }
    val button2: UIButton = run {
        val view = UIButton()
        view.setTitle("After", UIControl.State.normal)
        view.awakeFromNib()
        view
    }
    val button3: UIButton = run {
        val view = UIButton()
        view.setTitle("Last", UIControl.State.normal)
        view.awakeFromNib()
        view
    }
    var onGo: (() -> Unit)? = null
    var before = 0
    var stops = 0
    var after = 0
    var last = 0
    override fun viewDidLoad() {
        super.viewDidLoad()
        stopField.addTarget(this, action = { this.stopDone() }, `for` = UIControl.Event.editingDidEndOnExit)
        goField.addTarget(this, action = { this.goDone() }, `for` = UIControl.Event.editingDidEndOnExit)
        show()
    }
    fun show() {
        statusLabel.text = "B${before} S${stops} A${after} L${last}"
    }
    fun stopDone() {
        stops += 1
        stopField.isEnabled = false
        show()
    }
    fun goDone() {
        onGo?.invoke()
    }
    fun beforeTapped(sender: UIButton) {
        before += 1
        show()
    }
    fun afterTapped(sender: UIButton) {
        after += 1
        show()
    }
    fun lastTapped(sender: UIButton) {
        last += 1
        show()
    }
    companion object {
        fun instantiate(): HomeViewController {
            return HomeViewController()
        }
    }
}

