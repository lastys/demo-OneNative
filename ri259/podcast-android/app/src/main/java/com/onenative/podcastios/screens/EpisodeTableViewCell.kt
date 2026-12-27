package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

interface EpisodeActionDelegate {
    fun startDownload(`for`: EpisodeTableViewCell)
    fun cancelDownload(`for`: EpisodeTableViewCell)
    fun resumeDownload(`for`: EpisodeTableViewCell)
}

class EpisodeTableViewCell(style: UITableViewCell.CellStyle, reuseIdentifier: String?) : UITableViewCell(style = style, reuseIdentifier = reuseIdentifier) {
    lateinit var episodeNameLabel: UILabel
    lateinit var dateTimeLabel: UILabel
    lateinit var episodeDescriptionLabel: UILabel
    lateinit var utilityView: EpisodeUtilityView
    init {
        backgroundColor = UIColor.black
        selectionStyle = UITableViewCell.SelectionStyle.none
        episodeNameLabel = UILabel()
        episodeNameLabel.font = UIFont.systemFont(ofSize = 18)
        episodeNameLabel.textColor = UIColor.white
        dateTimeLabel = UILabel()
        dateTimeLabel.font = UIFont.systemFont(ofSize = 12)
        dateTimeLabel.textColor = UIColor.gray
        episodeDescriptionLabel = UILabel()
        episodeDescriptionLabel.font = UIFont.systemFont(ofSize = 14)
        episodeDescriptionLabel.textColor = UIColor.white
        episodeDescriptionLabel.textAlignment = NSTextAlignment.left
        episodeDescriptionLabel.numberOfLines = 3
        utilityView = EpisodeUtilityView(frame = CGRect.zero, isDownloaded = false)
        addSubview(episodeNameLabel)
        addSubview(episodeDescriptionLabel)
        addSubview(dateTimeLabel)
        addSubview(utilityView)
        setUpConstraints()
    }
    fun setUpConstraints() {
        val edgePadding = 18
        val nameRightPadding = 90
        val nameTopPadding = 18.5
        val dateTimeTopPadding = 4
        val descriptionTopPadding = 12
        val controlViewHeight = 54.5
        episodeNameLabel.snp.makeConstraints { make ->
            make.trailing.equalToSuperview().inset(nameRightPadding)
            make.top.equalToSuperview().offset(nameTopPadding)
            make.leading.equalTo(edgePadding)
        }
        dateTimeLabel.snp.makeConstraints { make ->
            make.top.equalTo(episodeNameLabel.snp.bottom).offset(dateTimeTopPadding)
            make.leading.trailing.equalTo(episodeNameLabel)
        }
        episodeDescriptionLabel.snp.makeConstraints { make ->
            make.leading.trailing.equalToSuperview().inset(edgePadding)
            make.bottom.equalTo(utilityView.snp.top)
            make.top.equalTo(dateTimeLabel.snp.bottom).offset(descriptionTopPadding)
        }
        utilityView.snp.makeConstraints { make ->
            make.leading.trailing.bottom.equalToSuperview()
            make.height.equalTo(controlViewHeight)
        }
    }
}

