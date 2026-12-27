package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class DiscoverCollectionViewCell(frame: CGRect = CGRect.zero) : UICollectionViewCell(frame = frame) {
    lateinit var faceImageView: UIImageView
    lateinit var durationDescriptionLabel: UILabel
    lateinit var minutesLabel: UILabel
    init {
        contentView.backgroundColor = UIColor.black
        faceImageView = UIImageView()
        faceImageView.contentMode = UIView.ContentMode.scaleAspectFit
        contentView.addSubview(faceImageView)
        durationDescriptionLabel = UILabel()
        durationDescriptionLabel.font = UIFont.systemFont(ofSize = 20, weight = UIFont.Weight.semibold)
        durationDescriptionLabel.textColor = UIColor.white
        durationDescriptionLabel.textAlignment = NSTextAlignment.center
        contentView.addSubview(durationDescriptionLabel)
        minutesLabel = UILabel()
        minutesLabel.font = UIFont.systemFont(ofSize = 18)
        minutesLabel.textColor = UIColor.lightGray
        minutesLabel.textAlignment = NSTextAlignment.center
        contentView.addSubview(minutesLabel)
        setUpConstraints()
    }
    fun setUpConstraints() {
        val faceImageHeight: Float = 280.0f
        val faceImageDurationDescriptionLabelVerticalSpacing: Float = 16.0f
        val durationDescriptionLabelMinutesLabelVerticalSpacing: Float = 8.0f
        faceImageView.snp.makeConstraints { make ->
            make.top.centerX.equalToSuperview()
            make.height.equalTo(faceImageHeight)
            make.centerX.equalToSuperview()
        }
        durationDescriptionLabel.snp.makeConstraints { make ->
            make.top.equalTo(faceImageView.snp.bottom).offset(faceImageDurationDescriptionLabelVerticalSpacing)
            make.centerX.equalToSuperview()
        }
        minutesLabel.snp.makeConstraints { make ->
            make.centerX.equalToSuperview()
            make.top.equalTo(durationDescriptionLabel.snp.bottom).offset(durationDescriptionLabelMinutesLabelVerticalSpacing)
        }
    }
    companion object {
        var faceImageHeight: Float = 98.5f
    }
}

