package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class EpisodeUtilityView(frame: CGRect, isDownloaded: Boolean) : UIView(frame = frame) {
    lateinit var playButton: UIButton
    lateinit var downloadButton: UIButton
    var isDownloaded: Boolean = false
    init {
        playButton = UIButton()
        playButton.setTitle("Play", `for` = UIControl.State.normal)
        playButton.titleLabel?.font = UIFont.systemFont(ofSize = 14)
        playButton.setTitleColor(UIColor.gray, `for` = UIControl.State.normal)
        playButton.setImage(UIImage(named = "play_icon")!!, `for` = UIControl.State.normal)
        downloadButton = UIButton()
        downloadButton.titleLabel?.font = UIFont.systemFont(ofSize = 14)
        downloadButton.setTitleColor(UIColor.gray, `for` = UIControl.State.normal)
        downloadButton.setTitle(if (isDownloaded) "Downloaded" else "Download", `for` = UIControl.State.normal)
        downloadButton.setImage(if (isDownloaded) UIImage(named = "downloaded_icon")!! else UIImage(named = "download_icon")!!, `for` = UIControl.State.normal)
        addSubview(playButton)
        addSubview(downloadButton)
        setUpConstraints()
    }
    fun setUpConstraints() {
        val sidePadding = 18
        val playButtonSize = CGSize(width = 16, height = 18)
        val downloadButtonSize = CGSize(width = 16, height = 16)
        playButton.snp.makeConstraints { make ->
            make.leading.equalToSuperview().offset(sidePadding)
            make.top.bottom.equalToSuperview()
        }
        playButton.imageView?.snp?.makeConstraints { make ->
            make.size.equalTo(playButtonSize)
            make.leading.centerY.equalToSuperview()
        }
        downloadButton.snp.makeConstraints { make ->
            make.trailing.equalToSuperview().inset(sidePadding)
            make.top.bottom.equalToSuperview()
        }
        downloadButton.imageView?.snp?.makeConstraints { make ->
            make.size.equalTo(downloadButtonSize)
            make.leading.centerY.equalToSuperview()
        }
    }
}

