package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class PodcastTableViewCell(style: UITableViewCell.CellStyle, reuseIdentifier: String?) : UITableViewCell(style = style, reuseIdentifier = reuseIdentifier) {
    lateinit var podcastImageView: UIImageView
    lateinit var podcastNameLabel: UILabel
    lateinit var podcastPublisherLabel: UILabel
    init {
        backgroundColor = UIColor.white
        selectionStyle = UITableViewCell.SelectionStyle.none
        podcastImageView = UIImageView()
        podcastImageView.clipsToBounds = true
        podcastNameLabel = UILabel()
        podcastNameLabel.font = UIFont.systemFont(ofSize = 16)
        podcastPublisherLabel = UILabel()
        podcastPublisherLabel.font = UIFont.systemFont(ofSize = 12)
        addSubview(podcastImageView)
        addSubview(podcastNameLabel)
        addSubview(podcastPublisherLabel)
        setUpConstraints()
    }
    fun setUpConstraints() {
        val padding = 10
        val imageHeight = 75
        podcastImageView.snp.makeConstraints { make ->
            make.top.leading.equalToSuperview().offset(padding)
            make.height.width.equalTo(imageHeight)
            make.bottom.lessThanOrEqualToSuperview().inset(padding)
        }
        podcastNameLabel.snp.makeConstraints { make ->
            make.top.equalTo(podcastImageView)
            make.leading.equalTo(podcastImageView.snp.trailing).offset(padding)
            make.trailing.equalToSuperview().inset(padding)
        }
        podcastPublisherLabel.snp.makeConstraints { make ->
            make.top.equalTo(podcastNameLabel.snp.bottom)
            make.leading.trailing.equalTo(podcastNameLabel)
        }
    }
    companion object {
        val cellReuseId = "podcastCell"
    }
}

