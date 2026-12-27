package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class PlayerViewController  : ViewController() {
    val player = AVQueuePlayer()
    val timeRemainingFormatter: DateComponentsFormatter = run {
        val formatter = DateComponentsFormatter()
        formatter.zeroFormattingBehavior = listOf(DateComponentsFormatter.ZeroFormattingBehavior.pad)
        formatter.allowedUnits = listOf(Calendar.Component.minute, Calendar.Component.second)
        formatter
    }
    var timeObserverToken: Any? = null
    var durationObserverToken: Any? = null
    var rateObserverToken: Any? = null
    var statusObserverToken: Any? = null
    var currentObserverToken: Any? = null
    var nowPlayingInfo: MutableMap<String, Any>? = null
    var nowPlayingArtwork: MPMediaItemArtwork? = null
    var current: Episode? = null
    var queue: MutableList<Episode> = mutableListOf()
    lateinit var controlsView: PlayerControlsView
    lateinit var playerView: PlayerView
    lateinit var containerView: UIView
    var episodeImageView: UIImageView? = null
    var currentTime: Double
        get() = CMTimeGetSeconds(player.currentTime())
        set(value) {
            val newTime = CMTimeMakeWithSeconds(value, preferredTimescale = 1)
            player.seek(to = newTime, toleranceBefore = CMTime.zero, toleranceAfter = CMTime.zero)
        }
    val duration: Double
        get() {
            val currentItem = player.currentItem ?: return 0.0
            return CMTimeGetSeconds(currentItem.duration)
        }
    var rate: Float
        get() = player.rate
        set(value) {
            player.rate = value
        }
    val playerLayer: AVPlayerLayer?
        get() = playerView.playerLayer
    override fun viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.black
        containerView = UIView()
        containerView.backgroundColor = UIColor.clear
        view.addSubview(containerView)
        episodeImageView = UIImageView(image = null)
        containerView.addSubview(episodeImageView!!)
        playerView = PlayerView()
        containerView.addSubview(playerView)
        controlsView = PlayerControlsView(frame = CGRect.zero)
        view.addSubview(controlsView)
        controlsView.playPauseButton.addTarget(this, action = { sender: Any? -> this.playPauseButtonWasPressed(sender.asSender()) }, UIControl.Event.touchUpInside)
        controlsView.forwardButton.addTarget(this, action = { sender: Any? -> this.skipForwardButtonWasPressed(sender.asSender()) }, UIControl.Event.touchUpInside)
        controlsView.rewindButton.addTarget(this, action = { sender: Any? -> this.skipBackButtonWasPressed(sender.asSender()) }, UIControl.Event.touchUpInside)
        controlsView.timeSlider.addTarget(this, action = { sender: Any? -> this.timeSliderDidChange(sender.asSender()) }, UIControl.Event.valueChanged)
        setupConstraints()
        configureCommands()
    }
    fun setupConstraints() {
        val controlsHeight: Float = 250.0f
        playerView.snp.makeConstraints { make ->
            make.edges.equalToSuperview()
        }
        episodeImageView!!.snp.makeConstraints { make ->
            make.leading.trailing.equalToSuperview().inset(24)
            make.centerY.equalToSuperview()
            make.height.equalTo(episodeImageView!!.snp.width)
        }
        containerView.snp.makeConstraints { make ->
            make.leading.trailing.top.equalToSuperview()
            make.bottom.equalTo(controlsView.snp.top)
        }
        controlsView.snp.makeConstraints { make ->
            make.leading.trailing.bottom.equalToSuperview()
            make.height.equalTo(controlsHeight)
        }
    }
    override fun viewWillAppear(animated: Boolean) {
        super.viewWillAppear(animated)
        durationObserverToken = observeValue(of = { this.player.currentItem?.duration }) { strongSelf, change ->
            val newDuration: CMTime
            run {
                val t = change.newValue
                val time = if (t != null) t else null
                if (t != null && time != null) {
                    newDuration = time
                } else {
                    newDuration = CMTime.zero
                }
            }
            strongSelf.updateDuration(newDuration)
        }
        rateObserverToken = observeValue(of = { this.player.rate }) { strongSelf, change ->
            val newRate = change.newValue!!
            val buttonImageName = if (newRate == 0.0.toFloat()) "player_play_icon" else "player_pause_icon"
            val buttonImage = UIImage(named = buttonImageName)
            strongSelf.controlsView.playPauseButton.setImage(buttonImage, `for` = UIControl.State.normal)
        }
        statusObserverToken = observeValue(of = { this.player.currentItem?.status }) { strongSelf, change ->
            val newStatus: AVPlayerItem.Status
            run {
                val status = change.newValue
                if (status != null) {
                    newStatus = status!!
                } else {
                    newStatus = AVPlayerItem.Status.unknown
                }
            }
            if (newStatus == AVPlayerItem.Status.failed) {
                strongSelf.handleError(with = strongSelf.player.currentItem?.error?.localizedDescription, error = strongSelf.player.currentItem?.error)
            }
        }
        currentObserverToken = observeValue(of = { this.player.currentItem }) { strongSelf, _ ->
            strongSelf.updateNowPlayingArtwork()
            strongSelf.updateNowPlayingInfo()
        }
        playerView.playerLayer.player = player
        val interval = CMTimeMake(value = 1, timescale = 1)
        timeObserverToken = player.addPeriodicTimeObserver(forInterval = interval, queue = DispatchQueue.main) { time ->
            val timeElapsed = Float(CMTimeGetSeconds(time))
            run {
                val strongSelf = this
                if (strongSelf != null && !strongSelf.controlsView.timeSlider.isSelected) {
                    strongSelf.controlsView.timeSlider.value = Float(timeElapsed)
                    strongSelf.controlsView.leftTimeLabel.text = strongSelf.createTimeString(time = timeElapsed)
                    strongSelf.updateNowPlayingInfo()
                }
            }
        }
    }
    override fun viewDidDisappear(animated: Boolean) {
        super.viewDidDisappear(animated)
        run {
            val timeObserverToken = timeObserverToken
            if (timeObserverToken != null) {
                player.removeTimeObserver(timeObserverToken)
                this.timeObserverToken = null
            }
        }
    }
    fun playPauseButtonWasPressed(sender: UIButton) {
        if (player.rate == 0.0.toFloat()) {
            if (currentTime == duration) {
                currentTime = 0.0
            }
            player.play()
        } else {
            player.pause()
        }
    }
    fun skip(seconds: Double) {
        val item = player.currentItem ?: return
        val skipAmount = CMTime(seconds = seconds, preferredTimescale = CMTimeScale(1.0))
        val newTime = CMTimeAdd(item.currentTime(), skipAmount)
        player.currentItem?.seek(to = newTime, completionHandler = { _ ->
            this.updateNowPlayingInfo()
        })
    }
    fun skipBackButtonWasPressed(sender: UIButton) {
        skip(seconds = -30.0)
    }
    fun skipForwardButtonWasPressed(sender: UIButton) {
        skip(seconds = 30.0)
    }
    fun timeSliderDidChange(sender: UISlider) {
        currentTime = sender.value.toDouble()
    }
    fun handleError(with: String?, error: Throwable? = null) {
        NSLog("Error occurred with message: ${with!!}, error: ${error!!}.")
        val alertTitle = "alert.error.title"
        val alertMessage = with ?: "error.default.description"
        val alert = UIAlertController(title = alertTitle, message = alertMessage, preferredStyle = UIAlertControllerStyle.Alert)
        val alertActionTitle = "alert.error.actions.OK"
        val alertAction = UIAlertAction(title = alertActionTitle, style = UIAlertActionStyle.Default)
        alert.addAction(alertAction)
        UiAlerts.present(alert)
    }
    fun play(episode: Episode) {
        current = episode
        val encl = current?.enclosure ?: run { /* TODO: handle error */ return }
        val url = encl.url ?: run { /* TODO: handle error */ return }
        // TODO: update for downloaded episodes
        val asset = AVAsset(url = url) // Use Assets for trimming later
        val item = AVPlayerItem(asset = asset)
        player.automaticallyWaitsToMinimizeStalling = false
        player.pause()
        player.replaceCurrentItem(with = item)
        player.play()
        updateNowPlayingInfo()
    }
    fun addToQueue(episode: Episode, at: Int? = null) {
        if (queue.isEmpty()) {
            play(episode)
            return
        }
        run {
            val i = at
            if (i != null) {
                queue.add(i, episode)
            } else {
                queue.add(episode)
            }
        }
    }
    fun updateDuration(newDuration: CMTime) {
        val hasValidDuration = newDuration.isNumeric && newDuration.value != 0.toLong()
        val newDurationSeconds = if (hasValidDuration) CMTimeGetSeconds(newDuration) else 0.0
        val currentTime = if (hasValidDuration) CMTimeGetSeconds(player.currentTime()).toFloat() else 0.0.toFloat()
                controlsView.timeSlider.maximumValue = newDurationSeconds.toFloat()
                controlsView.timeSlider.value = currentTime
                controlsView.timeSlider.isContinuous = true
                controlsView.rewindButton.isEnabled = hasValidDuration
                controlsView.playPauseButton.isEnabled = hasValidDuration
                controlsView.forwardButton.isEnabled = hasValidDuration
                controlsView.timeSlider.isEnabled = hasValidDuration
                controlsView.leftTimeLabel.isEnabled = hasValidDuration
                controlsView.leftTimeLabel.text = createTimeString(time = currentTime)
                controlsView.rightTimeLabel.isEnabled = hasValidDuration
                controlsView.rightTimeLabel.text = createTimeString(time = newDurationSeconds.toFloat())
    }
    fun configureCommands() {
        UIApplication.shared.beginReceivingRemoteControlEvents()
        val commandCenter = MPRemoteCommandCenter.shared()
        commandCenter.pauseCommand.addTarget() {
            this.playPauseButtonWasPressed(UIButton())
            MPRemoteCommandHandlerStatus.success
        }
        commandCenter.playCommand.addTarget() {
            this.playPauseButtonWasPressed(UIButton())
            MPRemoteCommandHandlerStatus.success
        }
        commandCenter.skipForwardCommand.addTarget() {
            this.skipForwardButtonWasPressed(UIButton())
            MPRemoteCommandHandlerStatus.success
        }
        commandCenter.skipBackwardCommand.addTarget() {
            this.skipBackButtonWasPressed(UIButton())
            MPRemoteCommandHandlerStatus.success
        }
        commandCenter.skipForwardCommand.preferredIntervals = listOf(30)
        commandCenter.skipBackwardCommand.preferredIntervals = listOf(30)
        commandCenter.changePlaybackPositionCommand.addTarget() { event -> this.handleChangePlaybackPositionCommandEvent(event = event as MPChangePlaybackPositionCommandEvent) }
    }
    fun handleChangePlaybackPositionCommandEvent(event: MPChangePlaybackPositionCommandEvent): MPRemoteCommandHandlerStatus {
        currentTime = event.positionTime.toDouble()
        return MPRemoteCommandHandlerStatus.success
    }
    fun updateNowPlayingArtwork() {
        if (!(episodeImageView != null)) { return }
        val guid = current?.guid ?: run { episodeImageView!!.image = null; return }
        val imageUrl = current?.podcast?.artworkUrl600 ?: run { episodeImageView!!.image = null; return }
        episodeImageView!!.setRemoteImage(with = imageUrl)
        ImageCache.default.retrieveImage(forKey = guid, options = null) { image, _ ->
            if (image != null) {
                val image = image!!
                // In this code snippet, the `cacheType` is .disk
                this.nowPlayingArtwork = MPMediaItemArtwork(boundsSize = CGSize(width = image.size.width, height = image.size.height)) { _ ->
                    image
                }
                this.updateNowPlayingInfo()
            } else {
                ImageDownloader.default.downloadImage(with = imageUrl, options = emptyList(), progressBlock = null) { imageDownloaded, _, _, _ ->
                    imageDownloaded?.let { image ->
                        ImageCache.default.store(image, forKey = guid)
                        this.nowPlayingArtwork = MPMediaItemArtwork(boundsSize = CGSize(width = image.size.width, height = image.size.height)) { _ ->
                            image
                        }
                        this.updateNowPlayingInfo()
                    }
                }
            }
        }
    }
    fun updateNowPlayingInfo() {
        val episode = current
        if (episode == null) {
            configureNowPlaying(null)
            return
        }
        val podcast = episode.podcast
        if (podcast == null) {
            configureNowPlaying(null)
            return
        }
        var nowPlayingInfoValue: Map<String, Any> = mapOf<String, Any>(MPMediaItemPropertyTitle to (episode.title ?: ""), MPMediaItemPropertyArtist to (podcast.title ?: ""), MPMediaItemPropertyAlbumTitle to (podcast.title ?: ""), MPNowPlayingInfoPropertyPlaybackRate to rate, MPNowPlayingInfoPropertyElapsedPlaybackTime to currentTime, MPMediaItemPropertyPlaybackDuration to duration)
        val image = nowPlayingArtwork
        if (image != null) {
            nowPlayingInfoValue = nowPlayingInfoValue + (MPMediaItemPropertyArtwork to image)
        }
        configureNowPlaying(nowPlayingInfoValue)
    }
    fun configureNowPlaying(info: Map<String, Any>?) {
        this.nowPlayingInfo = info?.toMutableMap()
        MPNowPlayingInfoCenter.default().nowPlayingInfo = info
    }
    fun createTimeString(time: Float): String {
        val components = DateComponents()
        components.second = max(0.0.toFloat(), time).toInt()
        return timeRemainingFormatter.string(from = components)!!
    }
}

private var playerViewControllerKVOContext = 0

