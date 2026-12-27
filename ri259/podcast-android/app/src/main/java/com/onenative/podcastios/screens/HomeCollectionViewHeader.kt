package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

interface HomeTableViewHeaderViewDelegate {
    fun homeTableViewHeaderView(tableHeader: HomeCollectionViewHeader, didPress: Action)
}

enum class Action {
    seeAll
}

class HomeCollectionViewHeader(frame: CGRect = CGRect.zero) : UICollectionReusableView(frame = frame) {
    lateinit var headerTitleLabel: UILabel
    lateinit var seeAllButton: UIButton
    var delegate: HomeTableViewHeaderViewDelegate? = null
    init {
        headerTitleLabel = UILabel()
        headerTitleLabel.font = UIFont.systemFont(ofSize = 22, weight = UIFont.Weight.bold)
        headerTitleLabel.textColor = UIColor.white
        addSubview(headerTitleLabel)
        seeAllButton = UIButton(type = UIButton.ButtonType.system)
        seeAllButton.setTitle("See all", `for` = UIControl.State.normal)
        seeAllButton.titleLabel?.font = UIFont.systemFont(ofSize = 12)
        seeAllButton.setTitleColor(UIColor.white, `for` = UIControl.State.normal)
        seeAllButton.isEnabled = true
        seeAllButton.addTarget(this, action = { this.didPressSeeAll() }, `for` = UIControl.Event.touchUpInside)
        addSubview(seeAllButton)
        setUpConstraints()
    }
    fun setUpConstraints() {
        val sidePadding: Float = 22.0f
        val bottomPadding: Float = 12.0f
        val seeAllButtonWidth: Float = 40.0f
        headerTitleLabel.snp.makeConstraints { make ->
            make.leading.equalToSuperview().offset(sidePadding)
            make.bottom.equalToSuperview().offset(-bottomPadding)
        }
        seeAllButton.snp.makeConstraints { make ->
            make.centerY.equalTo(headerTitleLabel)
            make.trailing.equalToSuperview().inset(sidePadding)
            make.height.equalTo(headerTitleLabel.snp.height)
            make.width.equalTo(seeAllButtonWidth)
        }
    }
    fun didPressSeeAll() {
        delegate?.homeTableViewHeaderView(this, didPress = Action.seeAll)
    }
}

