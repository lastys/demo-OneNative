package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class PodcastGridCollectionViewCell(frame: CGRect = CGRect.zero) : UICollectionViewCell(frame = frame) {
    var isNew: Boolean? = null
    lateinit var seriesImageView: UIImageView
    lateinit var newStickerView: NewStickerView
    init {
        seriesImageView = UIImageView()
        seriesImageView.setCornerRadius(forView = ViewSize.large)
        contentView.addSubview(seriesImageView)
        newStickerView = NewStickerView()
        newStickerView.isHidden = true
        seriesImageView.addSubview(newStickerView)
        newStickerView.bringSubviewToFront(newStickerView)
        setUpConstraints()
    }
    fun setUpConstraints() {
        val newStickerViewLeadingOffset: Float = 8.0f
        val newStickerViewBottomInset: Float = 8.0f
        val newStickerViewHeight: Float = 20.0f
        val newStickerViewWidth: Float = 43.0f
        seriesImageView.snp.makeConstraints { make ->
            make.edges.equalToSuperview()
        }
        newStickerView.snp.makeConstraints { make ->
            make.leading.equalToSuperview().offset(newStickerViewLeadingOffset)
            make.bottom.equalToSuperview().inset(newStickerViewBottomInset)
            make.height.equalTo(newStickerViewHeight)
            make.width.equalTo(newStickerViewWidth)
        }
    }
}

