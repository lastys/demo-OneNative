package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class PodcastTagsCollectionViewCell(frame: CGRect = CGRect.zero) : UICollectionViewCell(frame = frame) {
    lateinit var tagLabel: UILabel
    lateinit var borderView: UIView
    init {
        tagLabel = UILabel()
        tagLabel.font = UIFont.systemFont(ofSize = 16)
        tagLabel.textColor = UIColor.gray
        borderView = UIView()
        borderView.layer.borderWidth = 1f
        borderView.layer.borderColor = UIColor.gray.cgColor
        borderView.setCornerRadius(forView = ViewSize.small)
        addSubview(tagLabel)
        addSubview(borderView)
        setUpConstraints()
    }
    fun setUpConstraints() {
        val labelInset = 12
        tagLabel.snp.makeConstraints { make ->
            make.edges.equalToSuperview().inset(labelInset)
        }
        borderView.snp.makeConstraints { make ->
            make.edges.equalToSuperview()
        }
    }
    companion object {
        val cellReuseId = "tagCell"
    }
}

