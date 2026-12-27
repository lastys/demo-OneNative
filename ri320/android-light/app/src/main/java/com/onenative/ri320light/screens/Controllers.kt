package com.onenative.ri320light.screens

import com.onenative.ri320light.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class HelpViewController  : UIViewController() {
    val button1: UIButton = run {
        val view = UIButton()
        view.setTitle("Close", UIControl.State.normal)
        view.awakeFromNib()
        view
    }
    var onClose: (() -> Unit)? = null
    fun closeTapped(sender: UIButton) {
        onClose?.invoke()
    }
    companion object {
        fun instantiate(): HelpViewController {
            return HelpViewController()
        }
    }
}

class FixedViewController  : UIViewController() {
    val button1: UIButton = run {
        val view = UIButton()
        view.setTitle("Back", UIControl.State.normal)
        view.awakeFromNib()
        view
    }
    var onBack: (() -> Unit)? = null
    override fun viewDidLoad() {
        super.viewDidLoad()
        title = "Fixed colours"
    }
    fun backTapped(sender: UIButton) {
        onBack?.invoke()
    }
    companion object {
        fun instantiate(): FixedViewController {
            return FixedViewController()
        }
    }
}

class DetailViewController  : UIViewController() {
    val detailLabel: UILabel = run {
        val view = UILabel()
        view.text = "Detail"
        view.awakeFromNib()
        view
    }
    val button1: UIButton = run {
        val view = UIButton()
        view.setTitle("Done", UIControl.State.normal)
        view.awakeFromNib()
        view
    }
    var count = 0
    var onDone: (() -> Unit)? = null
    override fun viewDidLoad() {
        super.viewDidLoad()
        title = "Detail"
        detailLabel.text = "Bought ${count}"
    }
    fun doneTapped(sender: UIButton) {
        onDone?.invoke()
    }
    companion object {
        fun instantiate(): DetailViewController {
            return DetailViewController()
        }
    }
}

class HomeViewController  : UIViewController() {
    val countLabel: UILabel = run {
        val view = UILabel()
        view.text = "Count"
        view.awakeFromNib()
        view
    }
    val button1: UIButton = run {
        val view = UIButton()
        view.setTitle("Add", UIControl.State.normal)
        view.awakeFromNib()
        view
    }
    val button2: UIButton = run {
        val view = UIButton()
        view.setTitle("Buy", UIControl.State.normal)
        view.awakeFromNib()
        view
    }
    val button3: UIButton = run {
        val view = UIButton()
        view.setTitle("Help", UIControl.State.normal)
        view.awakeFromNib()
        view
    }
    val button4: UIButton = run {
        val view = UIButton()
        view.setTitle("Fixed colours", UIControl.State.normal)
        view.awakeFromNib()
        view
    }
    var onBuy: ((Int) -> Unit)? = null
    var onHelp: (() -> Unit)? = null
    var onFixed: (() -> Unit)? = null
    var count = 1
    override fun viewDidLoad() {
        super.viewDidLoad()
        countLabel.text = "Count: ${count}"
    }
    fun addTapped(sender: UIButton) {
        count += 1
        countLabel.text = "Count: ${count}"
    }
    fun buyTapped(sender: UIButton) {
        onBuy?.invoke(count)
    }
    fun helpTapped(sender: UIButton) {
        onHelp?.invoke()
    }
    fun fixedTapped(sender: UIButton) {
        onFixed?.invoke()
    }
    companion object {
        fun instantiate(): HomeViewController {
            return HomeViewController()
        }
    }
}

