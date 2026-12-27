package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class PlayerControlsView(frame: CGRect = CGRect.zero) : UIView(frame = frame) {
    lateinit var timeSlider: UISlider
    lateinit var rightTimeLabel: UILabel
    lateinit var leftTimeLabel: UILabel
    lateinit var playPauseButton: UIButton
    lateinit var forwardButton: UIButton
    lateinit var rewindButton: UIButton
    lateinit var speedButton: UIButton
    lateinit var settingsButton: UIButton
    init {
        backgroundColor = UIColor.clear
        timeSlider = UISlider()
        timeSlider.tintColor = UIColor.recastAquamarine()
        timeSlider.thumbTintColor = UIColor.recastAquamarine()
        timeSlider.isContinuous = false
        addSubview(timeSlider)
        leftTimeLabel = UILabel(frame = CGRect.zero)
        leftTimeLabel.font = UIFont.systemFont(ofSize = 12)
        leftTimeLabel.textColor = UIColor.lightGray
        leftTimeLabel.textAlignment = NSTextAlignment.left
        addSubview(leftTimeLabel)
        rightTimeLabel = UILabel(frame = CGRect.zero)
        rightTimeLabel.font = UIFont.systemFont(ofSize = 12)
        rightTimeLabel.textColor = UIColor.lightGray
        rightTimeLabel.textAlignment = NSTextAlignment.right
        addSubview(rightTimeLabel)
        playPauseButton = UIButton(frame = CGRect.zero)
        playPauseButton.adjustsImageWhenHighlighted = false
        playPauseButton.setImage(UIImage(named = "player_play_icon"), `for` = UIControl.State.normal)
        playPauseButton.tintColor = UIColor.white
        addSubview(playPauseButton)
        forwardButton = UIButton()
        forwardButton.setImage(UIImage(named = "player_skip_forward_icon")!!, `for` = UIControl.State.normal)
        forwardButton.adjustsImageWhenHighlighted = false
        forwardButton.tintColor = UIColor.white
        addSubview(forwardButton)
        speedButton = UIButton()
        speedButton.setTitleColor(UIColor.gray, `for` = UIControl.State.normal)
        speedButton.contentHorizontalAlignment = UIControl.ContentHorizontalAlignment.left
        speedButton.titleLabel?.font = UIFont.systemFont(ofSize = 14)
        speedButton.tintColor = UIColor.white
        addSubview(speedButton)
        settingsButton = UIButton()
        settingsButton.setImage(UIImage(named = "settingsButton")!!, `for` = UIControl.State.normal)
        settingsButton.tintColor = UIColor.white
        addSubview(settingsButton)
        rewindButton = UIButton()
        rewindButton.setImage(UIImage(named = "player_skip_backward_icon")!!, `for` = UIControl.State.normal)
        rewindButton.adjustsImageWhenHighlighted = false
        rewindButton.tintColor = UIColor.white
        addSubview(rewindButton)
        setupConstraints()
    }
    fun setupConstraints() {
        val sliderHeight: Float = 3.0f
        val marginSpacing: Float = 24.5f
        val playPauseButtonWidthMultiplier: Float = 0.21f
        val playPauseButtonTopOffset: Float = 40.0f
        val skipButtonWidthMultiplier: Float = 0.15f
        val skipForwardSpacing: Float = 17.5f
        val sliderTopOffset: Float = 26.5f
        val timeLabelSpacing: Float = 8.0f
        val speedButtonSize: CGSize = CGSize(width = 40, height = 18)
        val settingsButtonSize: Float = 22.0f
        timeSlider.snp.makeConstraints { make ->
            make.leading.trailing.equalToSuperview().inset(marginSpacing)
            make.top.equalToSuperview().inset(sliderTopOffset)
            make.height.equalTo(sliderHeight)
        }
        playPauseButton.snp.makeConstraints { make ->
            make.width.equalToSuperview().multipliedBy(playPauseButtonWidthMultiplier)
            make.height.equalTo(playPauseButton.snp.width)
            make.centerX.equalToSuperview()
            make.top.equalTo(timeSlider.snp.bottom).offset(playPauseButtonTopOffset)
        }
        forwardButton.snp.makeConstraints { make ->
            make.width.equalToSuperview().multipliedBy(skipButtonWidthMultiplier)
            make.height.equalTo(forwardButton.snp.width)
            make.centerY.equalTo(playPauseButton)
            make.leading.equalTo(playPauseButton.snp.trailing).offset(skipForwardSpacing)
        }
        rewindButton.snp.makeConstraints { make ->
            make.width.equalToSuperview().multipliedBy(skipButtonWidthMultiplier)
            make.height.equalTo(forwardButton.snp.width)
            make.centerY.equalTo(forwardButton)
            make.trailing.equalTo(playPauseButton.snp.leading).offset(0 - skipForwardSpacing)
        }
        speedButton.snp.makeConstraints { make ->
            make.size.equalTo(speedButtonSize)
            make.leading.equalTo(timeSlider)
            make.centerY.equalTo(forwardButton)
        }
        settingsButton.snp.makeConstraints { make ->
            make.size.equalTo(settingsButtonSize)
            make.centerY.equalTo(forwardButton)
            make.trailing.equalTo(timeSlider)
        }
        leftTimeLabel.snp.makeConstraints { make ->
            make.leading.equalToSuperview().offset(marginSpacing)
            make.top.equalTo(timeSlider.snp.bottom).offset(timeLabelSpacing)
        }
        rightTimeLabel.snp.makeConstraints { make ->
            make.trailing.equalToSuperview().inset(marginSpacing)
            make.top.equalTo(leftTimeLabel.snp.top)
        }
    }
}

