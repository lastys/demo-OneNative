package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class TopicsGridCollectionViewCell(frame: CGRect = CGRect.zero) : UICollectionViewCell(frame = frame) {
    lateinit var backgroundTileImageView: UIImageView
    lateinit var topicLabel: UILabel
    val topicTileAlpha: Float = 0.25f
    val backgroundColors: List<UIColor> = listOf(UIColor.rosyPink, UIColor.sea, UIColor.duskyBlue, UIColor.dullYellow)
    init {
        backgroundTileImageView = UIImageView()
        backgroundTileImageView.contentMode = UIView.ContentMode.scaleAspectFit
        backgroundTileImageView.alpha = 0.25f
        topicLabel = UILabel(frame = CGRect.zero)
        topicLabel.textAlignment = NSTextAlignment.center
        topicLabel.lineBreakMode = NSLineBreakMode.byWordWrapping
        topicLabel.numberOfLines = 0
        topicLabel.textColor = UIColor.white
        topicLabel.font = UIFont.boldSystemFont(ofSize = 16)
        addSubview(backgroundTileImageView)
        addSubview(topicLabel)
        setUpConstraints()
    }
    fun setUpConstraints() {
        val labelInset = 5
        backgroundTileImageView.snp.makeConstraints { make ->
            make.edges.equalToSuperview()
        }
        topicLabel.snp.makeConstraints { make ->
            make.center.equalToSuperview()
            make.leading.trailing.equalToSuperview().inset(labelInset)
        }
    }
}

