package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

enum class FilterType(val rawValue: String) {
    newest("Newest"),
    oldest("Oldest"),
    popular("Popular"),
    unlistened("Unlistened");

    fun tag(): Int {
        return when (this) {
            FilterType.newest -> 0
            FilterType.oldest -> 1
            FilterType.popular -> 2
            FilterType.unlistened -> 3
        }
    }
    companion object {
        val allCases: List<FilterType> get() = entries.toList()
    }
}

interface EpisodeFilterDelegate {
    fun filterEpisodes(by: FilterType)
}

class EpisodeFilterView(frame: CGRect = CGRect.zero) : UIView(frame = frame) {
    lateinit var stackView: UIStackView
    lateinit var underline: UIView
    lateinit var divider: UIView
    var selected: FilterType = FilterType.newest
    var delegate: PodcastDetailViewController? = null
    val underlineHeight = 2.5
    init {
        backgroundColor = UIColor.black
        stackView = UIStackView()
        stackView.axis = UIStackView.Axis.horizontal
        stackView.alignment = UIStackView.Alignment.fill
        stackView.distribution = UIStackView.Distribution.equalSpacing
        for (filter in FilterType.allCases) {
            val button = UIButton()
            button.tag = filter.tag()
            button.setTitle(filter.rawValue, `for` = UIControl.State.normal)
            button.addTarget(this, action = this::didSelect, `for` = UIControl.Event.touchUpInside)
            stackView.addArrangedSubview(button)
        }
        underline = UIView()
        underline.backgroundColor = UIColor.white
        underline.setCornerRadius(forView = ViewSize.small)
        divider = UIView()
        divider.backgroundColor = UIColor.gray
        addSubview(stackView)
        addSubview(underline)
        addSubview(divider)
        setUpConstraints()
    }
    fun setUpConstraints() {
        val edgeInset = 22
        val dividerHeight = 0.5
        stackView.snp.makeConstraints { make ->
            make.top.bottom.equalToSuperview()
            make.leading.trailing.equalToSuperview().inset(edgeInset)
        }
        underline.snp.makeConstraints { make ->
            make.height.equalTo(underlineHeight)
            make.leading.trailing.equalTo(stackView.subviews[selected.tag()])
            make.centerY.equalTo(stackView.snp.bottom)
        }
        divider.snp.makeConstraints { make ->
            make.height.equalTo(dividerHeight)
            make.leading.trailing.equalToSuperview()
            make.centerY.equalTo(underline.snp.bottom)
        }
    }
    fun didSelect(sender: UIButton) {
        selected = FilterType.allCases[sender.tag]
        delegate?.filterEpisodes(by = selected)
        UIView.animate(withDuration = 0.25) {
            this.underline.snp.remakeConstraints { make ->
                make.height.equalTo(this.underlineHeight)
                make.leading.trailing.equalTo(this.stackView.subviews[this.selected.tag()])
                make.centerY.equalTo(this.stackView.snp.bottom)
            }
            this.layoutSubviews()
        }
    }
}

