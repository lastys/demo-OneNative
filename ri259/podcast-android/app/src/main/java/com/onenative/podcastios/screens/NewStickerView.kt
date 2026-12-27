package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class NewStickerView(frame: CGRect = CGRect.zero) : UIView(frame = frame) {
    lateinit var stickerContainerView: UIView
    lateinit var newLabel: UILabel
    init {
        stickerContainerView = UIView()
        stickerContainerView.setCornerRadius(forView = ViewSize.small)
        stickerContainerView.backgroundColor = UIColor.red
        addSubview(stickerContainerView)
        newLabel = UILabel()
        newLabel.text = "NEW"
        newLabel.font = UIFont.systemFont(ofSize = 12, weight = UIFont.Weight.heavy)
        newLabel.textAlignment = NSTextAlignment.center
        newLabel.adjustsFontSizeToFitWidth = true
        newLabel.textColor = UIColor.white
        stickerContainerView.addSubview(newLabel)
        setUpConstraints()
    }
    fun setUpConstraints() {
        val stickerContainerViewHeight: Float = 20.0f
        val stickerContainerViewWidth: Float = 43.0f
        val newLabelEdgeInsets = UIEdgeInsets(top = 3, left = 8, bottom = 3, right = 8)
        stickerContainerView.snp.makeConstraints { make ->
            make.height.equalTo(stickerContainerViewHeight)
            make.width.equalTo(stickerContainerViewWidth)
        }
        newLabel.snp.makeConstraints { make ->
            make.edges.equalTo(newLabelEdgeInsets)
        }
    }
}

