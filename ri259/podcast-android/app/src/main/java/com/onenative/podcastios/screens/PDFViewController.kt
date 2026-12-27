package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class PDFViewController(var pdf: android.net.Uri?) : UIViewController() {
    lateinit var webView: UIWebView
    init { }
    override fun viewDidLoad() {
        super.viewDidLoad()
        webView = UIWebView()
        view.addSubview(webView)
        webView.snp.makeConstraints() { make -> make.edges.equalToSuperview() }
        webView.loadRequest(URLRequest(url = pdf!!))
    }
}

