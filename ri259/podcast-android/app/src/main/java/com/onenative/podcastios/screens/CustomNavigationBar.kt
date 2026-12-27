package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class CustomNavigationBar(frame: CGRect = CGRect.zero) : UIView(frame = frame) {
    lateinit var titleLabel: UILabel
    lateinit var subtitleLabel: UILabel
    lateinit var backgroundView: UIView
    lateinit var blurEffectView: UIVisualEffectView
    lateinit var backgroundImage: UIImageView
    var blurEffect: UIBlurEffect = UIBlurEffect(style = UIBlurEffect.Style.dark)
    var isTranslucent: Boolean = true
        set(value) {
            field = value
            isTranslucentDidSet()
        }
    private fun isTranslucentDidSet() {
        backgroundView.alpha = if (isTranslucent) 0.6f else 1.0f
        blurEffectView.effect = if (isTranslucent) blurEffect else null
    }
    var barColor: UIColor = UIColor.black
        set(value) {
            field = value
            barColorDidSet()
        }
    private fun barColorDidSet() {
        backgroundView.backgroundColor = barColor
    }
    var barImage: UIImage? = null
        set(value) {
            field = value
            barImageDidSet()
        }
    private fun barImageDidSet() {
        backgroundImage.image = barImage
    }
    var title: String? = null
        set(value) {
            field = value
            titleDidSet()
        }
    private fun titleDidSet() {
        titleLabel.text = title
    }
    var subtitle: String? = null
        set(value) {
            field = value
            subtitleDidSet()
        }
    private fun subtitleDidSet() {
        subtitleLabel.text = subtitle
        subtitleLabel.snp.remakeConstraints { make ->
            make.bottom.equalToSuperview().inset(bottomPadding)
            make.leading.trailing.equalToSuperview().inset(edgePadding)
            make.height.equalTo(titleLabel).multipliedBy(subtitleMultiplier)
        }
    }
    val subtitleMultiplier = 0.75
    val bottomPadding = 24
    val edgePadding = 36
    val minSubtitleHeight = 16
    init {
        backgroundView = UIView()
        backgroundView.alpha = 0.6f
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOffset = CGSize.zero
        layer.shadowOpacity = 0.6f
        layer.shadowRadius = 4.0f
        blurEffectView = UIVisualEffectView(effect = blurEffect)
        backgroundImage = UIImageView()
        backgroundImage.contentMode = UIView.ContentMode.scaleAspectFill
        backgroundImage.alpha = 0.2f
        backgroundImage.clipsToBounds = true
        backgroundView.addSubview(backgroundImage)
        titleLabel = UILabel()
        titleLabel.font = UIFont.boldSystemFont(ofSize = 72)
        titleLabel.textColor = UIColor.white
        titleLabel.textAlignment = NSTextAlignment.center
        titleLabel.adjustsFontSizeToFitWidth = true
        titleLabel.minimumScaleFactor = 0f
        titleLabel.numberOfLines = 0
        subtitleLabel = UILabel()
        subtitleLabel.font = UIFont.systemFont(ofSize = 72)
        subtitleLabel.textColor = UIColor.gray
        subtitleLabel.textAlignment = NSTextAlignment.center
        subtitleLabel.adjustsFontSizeToFitWidth = true
        subtitleLabel.minimumScaleFactor = 0f
        subtitleLabel.numberOfLines = 0
        addSubview(backgroundView)
        addSubview(blurEffectView)
        addSubview(titleLabel!!)
        addSubview(subtitleLabel)
        setUpConstraints()
    }
    fun setUpConstraints() {
        val topPadding = UIApplication.shared.statusBarFrame.height + 10
        val maxTitleHeight = 42
        val minTitleHeight = 22
        backgroundView.snp.makeConstraints() { make -> make.edges.equalToSuperview() }
        blurEffectView.snp.makeConstraints() { make -> make.edges.equalTo(backgroundView) }
        backgroundImage.snp.makeConstraints() { make -> make.edges.equalToSuperview() }
        titleLabel.snp.makeConstraints() { make ->
            make.top.greaterThanOrEqualToSuperview().offset(topPadding)
            make.bottom.equalTo(subtitleLabel.snp.top)
            make.leading.trailing.equalToSuperview().inset(edgePadding)
            make.height.greaterThanOrEqualTo(minTitleHeight)
            make.height.lessThanOrEqualTo(maxTitleHeight)
        }
        subtitleLabel.snp.makeConstraints() { make ->
            make.bottom.equalToSuperview().inset(bottomPadding)
            make.leading.trailing.equalToSuperview().inset(edgePadding)
        }
    }
    companion object {
        val height = 90 + UIApplication.shared.statusBarFrame.height
        val smallHeight = 50 + UIApplication.shared.statusBarFrame.height
    }
}

