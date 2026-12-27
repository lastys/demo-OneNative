package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class ContinueListeningCollectionViewCell(frame: CGRect = CGRect.zero) : UICollectionViewCell(frame = frame) {
    lateinit var podcastImageView: UIImageView
    lateinit var podcastDarkOverlayView: UIView
    lateinit var podcastPlayButtonRoundView: UIView
    lateinit var podcastPlayImageView: UIImageView
    lateinit var podcastLabel: UILabel
    lateinit var titleLabel: UILabel
    lateinit var detailLabel: UILabel
    lateinit var timeLeftLabel: UILabel
    lateinit var progressView: UIProgressView
    init {
        backgroundColor = UIColor.black
        podcastImageView = UIImageView()
        podcastImageView.setCornerRadius(forView = ViewSize.large)
        contentView.addSubview(podcastImageView)
        podcastDarkOverlayView = UIView()
        podcastDarkOverlayView.backgroundColor = UIColor.black
        podcastDarkOverlayView.alpha = 0.6f
        podcastDarkOverlayView.setCornerRadius(forView = ViewSize.large)
        contentView.addSubview(podcastDarkOverlayView)
        podcastPlayImageView = UIImageView(image = UIImage(named = "play_artwork_overlay")!!)
        podcastDarkOverlayView.addSubview(podcastPlayImageView)
        podcastLabel = UILabel()
        podcastLabel.formatAsSubtitle()
        contentView.addSubview(podcastLabel)
        titleLabel = UILabel()
        titleLabel.font = UIFont.systemFont(ofSize = 16, weight = UIFont.Weight.semibold)
        titleLabel.textColor = UIColor.white
        titleLabel.lineBreakMode = NSLineBreakMode.byWordWrapping
        titleLabel.numberOfLines = 2
        contentView.addSubview(titleLabel!!)
        detailLabel = UILabel()
        detailLabel.font = UIFont.systemFont(ofSize = 12)
        detailLabel.textColor = UIColor.lightGray
        contentView.addSubview(detailLabel)
        timeLeftLabel = UILabel()
        timeLeftLabel.font = UIFont.systemFont(ofSize = 12)
        timeLeftLabel.textColor = UIColor.recastAquamarine()
        contentView.addSubview(timeLeftLabel)
        progressView = UIProgressView(progressViewStyle = UIProgressView.Style.default)
        progressView.progressTintColor = UIColor.recastAquamarine()
        progressView.trackTintColor = UIColor.darkGray
        progressView.progress = 0.5f
        contentView.addSubview(progressView)
        setupConstraints()
    }
    fun setupConstraints() {
        val imageViewWidth: Float = 108.0f
        val imageViewHeight: Float = 108.0f
        val seriesPlayButtonHeightWidth: Float = 16.0f
        val titleLabelWidth: Float = 165.0f
        val detailLabelHeight: Float = 30.0f
        val timeLeftLabelHeight: Float = 18.0f
        val titleLabelSeriesImageViewHorizontalSpacing: Float = 12.0f
        val titleLabelDetailLabelVerticalSpacing: Float = 3.5f
        val detailLabelTimeLeftLabelVerticalSpacing: Float = 6.0f
        val progressViewHeight: Float = 6.0f
        podcastImageView.snp.makeConstraints { make ->
            make.top.leading.equalTo(contentView)
            make.width.equalTo(imageViewWidth)
            make.height.equalTo(imageViewHeight)
        }
        podcastDarkOverlayView.snp.makeConstraints { make ->
            make.edges.equalTo(podcastImageView)
        }
        podcastPlayImageView.snp.makeConstraints { make ->
            make.centerX.centerY.equalToSuperview()
            make.height.width.equalTo(seriesPlayButtonHeightWidth)
        }
        podcastLabel.snp.makeConstraints { make ->
            make.top.equalTo(contentView)
            make.leading.equalTo(podcastImageView.snp.trailing).offset(titleLabelSeriesImageViewHorizontalSpacing)
            make.height.equalTo(detailLabelHeight)
        }
        titleLabel.snp.makeConstraints { make ->
            make.top.equalTo(podcastLabel.snp.bottom).offset(titleLabelDetailLabelVerticalSpacing)
            make.leading.equalTo(podcastLabel)
            make.width.equalTo(titleLabelWidth)
        }
        detailLabel.snp.makeConstraints { make ->
            make.top.equalTo(titleLabel.snp.bottom).offset(titleLabelDetailLabelVerticalSpacing)
            make.leading.width.equalTo(titleLabel!!)
            make.height.equalTo(detailLabelHeight)
        }
        timeLeftLabel.snp.makeConstraints { make ->
            make.top.equalTo(detailLabel.snp.bottom).offset(detailLabelTimeLeftLabelVerticalSpacing)
            make.leading.width.equalTo(titleLabel!!)
            make.height.equalTo(timeLeftLabelHeight)
        }
        progressView.snp.makeConstraints { make ->
            make.leading.trailing.bottom.equalTo(podcastImageView)
            make.height.equalTo(progressViewHeight)
        }
    }
}

