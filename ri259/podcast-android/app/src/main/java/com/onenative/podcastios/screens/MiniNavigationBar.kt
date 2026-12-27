package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class MiniNavigationBar(frame: CGRect = CGRect.zero) : UIView(frame = frame) {
    lateinit var titleLabel: UILabel
    lateinit var subtitleLabel: UILabel
    lateinit var imageContainerView: UIView
    lateinit var backgroundImage: UIImageView
    var gradientLayer: CAGradientLayer? = null
    init {
        backgroundColor = UIColor.clear
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOffset = CGSize.zero
        layer.shadowOpacity = 0.0f
        layer.shadowRadius = 6.0f
        imageContainerView = UIView()
        imageContainerView.clipsToBounds = true
        backgroundImage = UIImageView()
        backgroundImage.clipsToBounds = true
        backgroundImage.contentMode = UIView.ContentMode.scaleAspectFill
        imageContainerView.addSubview(backgroundImage)
        gradientLayer = CAGradientLayer()
        gradientLayer!!.colors = listOf(UIColor(red = 51 / 255.0, green = 51 / 255.0, blue = 51 / 255.0, alpha = 0.9).cgColor, UIColor.black.cgColor)
        gradientLayer!!.locations = listOf(0.0, 0.9)
        backgroundImage.layer.addSublayer(gradientLayer!!)
        titleLabel = UILabel()
        titleLabel.font = UIFont.boldSystemFont(ofSize = 22)
        titleLabel.textColor = UIColor.white
        titleLabel.textAlignment = NSTextAlignment.center
        subtitleLabel = UILabel()
        subtitleLabel.font = UIFont.systemFont(ofSize = 16)
        subtitleLabel.textColor = UIColor.gray
        subtitleLabel.textAlignment = NSTextAlignment.center
        addSubview(imageContainerView)
        addSubview(titleLabel!!)
        addSubview(subtitleLabel)
        setUpConstraints()
    }
    fun setUpConstraints() {
        val topPadding = UIApplication.shared.statusBarFrame.height + 5
        val edgePadding = 36
        val titleHeight = 30
        val subtitleHeight = 21
        val imageHeight: CGFloat = 374.5f + UIApplication.shared.statusBarFrame.height
        imageContainerView.snp.makeConstraints() { make -> make.edges.equalToSuperview() }
        backgroundImage.snp.makeConstraints() { make ->
            make.top.leading.trailing.equalToSuperview()
            make.height.equalTo(imageHeight)
        }
        titleLabel.snp.makeConstraints() { make ->
            make.top.equalToSuperview().offset(topPadding)
            make.leading.trailing.equalToSuperview().inset(edgePadding)
            make.height.equalTo(titleHeight)
        }
        subtitleLabel.snp.makeConstraints() { make ->
            make.top.equalTo(titleLabel.snp.bottom)
            make.leading.trailing.equalToSuperview().inset(edgePadding)
            make.height.equalTo(subtitleHeight)
        }
    }
    companion object {
        val height = 70 + UIApplication.shared.statusBarFrame.height
    }
}

