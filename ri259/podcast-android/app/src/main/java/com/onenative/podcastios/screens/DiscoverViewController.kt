package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class DiscoverViewController  : UIViewController(), UICollectionViewDelegate, UICollectionViewDelegateFlowLayout, UICollectionViewDataSource {
    lateinit var titleLabel: UILabel
    lateinit var durationSelectorCollectionView: UICollectionView
    lateinit var durationSelectorPageControl: UIPageControl
    val durationSelectorReuse = "durationSelectorReuse"
    override fun viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.black
        titleLabel = UILabel()
        titleLabel.text = "How much time do you have right now?"
        titleLabel.font = UIFont.systemFont(ofSize = 24, weight = UIFont.Weight.medium)
        titleLabel.textColor = UIColor.white
        titleLabel.lineBreakMode = NSLineBreakMode.byWordWrapping
        titleLabel.numberOfLines = 2
        view.addSubview(titleLabel!!)
        val layout = UICollectionViewFlowLayout()
        layout.scrollDirection = UICollectionView.ScrollDirection.horizontal
        layout.itemSize = CGSize(width = view.frame.width, height = view.frame.width * 2 / 3)
        durationSelectorCollectionView = UICollectionView(frame = CGRect.zero, collectionViewLayout = layout)
        durationSelectorCollectionView.delegate = this
        durationSelectorCollectionView.dataSource = this
        durationSelectorCollectionView.backgroundColor = UIColor.black
        durationSelectorCollectionView.showsVerticalScrollIndicator = false
        durationSelectorCollectionView.showsHorizontalScrollIndicator = false
        durationSelectorCollectionView.isPagingEnabled = true
        view.addSubview(durationSelectorCollectionView)
        durationSelectorCollectionView.register(DiscoverCollectionViewCell::class, forCellWithReuseIdentifier = durationSelectorReuse)
        durationSelectorPageControl = UIPageControl()
        durationSelectorPageControl.numberOfPages = durationSelectorCollectionView.numberOfItems(inSection = 0)
        view.addSubview(durationSelectorPageControl)
        setUpConstraints()
    }
    fun setUpConstraints() {
        val searchBarTitleLabelHorizontalSpacing: Float = 10.3f
        val titleLabelCollectionViewHorizontalSpacing: Float = 28.7f
        val collectionViewPageControlVerticalSpacing: Float = 12.0f
        val titleLabelSideInset: Float = 33.0f
        val collectionViewHeight: Float = 450.0f
        titleLabel.snp.makeConstraints { make ->
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(searchBarTitleLabelHorizontalSpacing)
            make.leading.trailing.equalTo(view.safeAreaLayoutGuide).inset(titleLabelSideInset)
        }
        durationSelectorCollectionView.snp.makeConstraints { make ->
            make.top.equalTo(titleLabel.snp.bottom).offset(titleLabelCollectionViewHorizontalSpacing)
            make.height.equalTo(collectionViewHeight)
            make.leading.trailing.equalToSuperview()
        }
        durationSelectorPageControl.snp.makeConstraints { make ->
            make.top.equalTo(durationSelectorCollectionView.snp.bottom).offset(collectionViewPageControlVerticalSpacing)
            make.centerX.equalTo(durationSelectorCollectionView)
        }
    }
    override fun scrollViewDidScroll(scrollView: UIScrollView) {
        val scrollViewOffsetRatio = scrollView.contentOffset.x / scrollView.frame.width
        durationSelectorPageControl.currentPage = scrollViewOffsetRatio.toInt()
    }
    override fun collectionViewNumberOfItemsInSection(collectionView: UICollectionView, section: Int): Int {
        return EpisodeDuration.allCases.count()
    }
    override fun collectionViewCellForItemAt(collectionView: UICollectionView, indexPath: IndexPath): UICollectionViewCell {
        val cell = collectionView.dequeueReusableCell(withReuseIdentifier = durationSelectorReuse, indexPath) as DiscoverCollectionViewCell
        cell.faceImageView.image = EpisodeDuration.allCases[indexPath.item].faceImage
        cell.durationDescriptionLabel.text = EpisodeDuration.allCases[indexPath.item].rawValue
        val durationRange = EpisodeDuration.allCases[indexPath.item].durationRange
        cell.minutesLabel.text = "${durationRange.component1()} - ${durationRange.component2()} mins"
        return cell
    }
}

enum class EpisodeDuration(val rawValue: String) {
    asap("Gotta Go ASAP"),
    moment("A Moment to Spare"),
    relax("Kick Back & Relax"),
    longRide("In for a Long Ride");

    val durationRange: Pair<Int, Int>
        get() {
            return when (this) {
                EpisodeDuration.asap -> Pair(10, 15)
                EpisodeDuration.moment -> Pair(20, 30)
                EpisodeDuration.relax -> Pair(40, 50)
                EpisodeDuration.longRide -> Pair(60, 90)
            }
        }
    val faceImage: UIImage
        get() {
            return when (this) {
                EpisodeDuration.asap -> UIImage(named = "red")!!
                EpisodeDuration.moment -> UIImage(named = "yellow")!!
                EpisodeDuration.relax -> UIImage(named = "blue")!!
                EpisodeDuration.longRide -> UIImage(named = "green")!!
            }
        }
    companion object {
        val allCases: List<EpisodeDuration> get() = entries.toList()
    }
}

