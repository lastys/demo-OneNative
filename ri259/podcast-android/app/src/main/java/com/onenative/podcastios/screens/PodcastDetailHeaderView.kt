package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class PodcastDetailHeaderView(frame: CGRect = CGRect.zero) : UIView(frame = frame), UICollectionViewDelegate, UICollectionViewDataSource {
    lateinit var gradientView: UIView
    lateinit var gradientLayer: CAGradientLayer
    lateinit var imageView: UIImageView
    lateinit var titleLabel: UILabel
    lateinit var publisherLabel: UILabel
    lateinit var subscribeButton: UIButton
    lateinit var tagsCollectionView: UICollectionView
    var podcastGenres: List<String>? = null
    lateinit var filterView: EpisodeFilterView
    lateinit var stickyHeader: MiniNavigationBar
    val cellReuseId = PodcastTagsCollectionViewCell.cellReuseId
    val collectionViewEstimatedItemSize = CGSize(width = 64, height = 34)
    val collectionViewItemSize = UICollectionViewFlowLayout.automaticSize
    val collectionViewSectionInset = UIEdgeInsets(top = 0, left = 22, bottom = 0, right = 0)
    val collectionViewMinimumInteritemSpacing: Float = 18.0f
    init {
        backgroundColor = UIColor.clear
        imageView = UIImageView()
        titleLabel = UILabel()
        titleLabel.font = UIFont.boldSystemFont(ofSize = 22)
        titleLabel.textColor = UIColor.white
        titleLabel.textAlignment = NSTextAlignment.center
        publisherLabel = UILabel()
        publisherLabel.font = UIFont.systemFont(ofSize = 16)
        publisherLabel.textColor = UIColor.gray
        publisherLabel.textAlignment = NSTextAlignment.center
        subscribeButton = UIButton()
        subscribeButton.setTitle("Subscribe", `for` = UIControl.State.normal)
        subscribeButton.titleLabel?.font = UIFont.systemFont(ofSize = 16)
        subscribeButton.backgroundColor = UIColor.recastAquamarine()
        subscribeButton.setCornerRadius(forView = ViewSize.small)
        val layout = UICollectionViewFlowLayout()
        layout.scrollDirection = UICollectionView.ScrollDirection.horizontal
        layout.estimatedItemSize = collectionViewEstimatedItemSize
        layout.itemSize = collectionViewItemSize
        layout.minimumInteritemSpacing = collectionViewMinimumInteritemSpacing
        layout.sectionInset = collectionViewSectionInset
        tagsCollectionView = UICollectionView(frame = CGRect.zero, collectionViewLayout = layout)
        tagsCollectionView.delegate = this
        tagsCollectionView.dataSource = this
        tagsCollectionView.backgroundColor = UIColor.clear
        tagsCollectionView.register(PodcastTagsCollectionViewCell::class, forCellWithReuseIdentifier = cellReuseId)
        filterView = EpisodeFilterView()
        addSubview(imageView!!)
        addSubview(titleLabel!!)
        addSubview(publisherLabel)
        addSubview(subscribeButton)
        addSubview(tagsCollectionView)
        addSubview(filterView)
        setUpConstraints()
    }
    fun setUpConstraints() {
        val imageHeight = 79
        val imageTopPadding = UIApplication.shared.statusBarFrame.height + 25
        val edgePadding = 36
        val imageBottomPadding = 16.5
        val titleHeight = 30
        val publisherHeight = 21
        val subscribeButtonPadding = 18
        val subscribeButtonSize = CGSize(width = 146, height = 34)
        val collectionViewBottomPadding = 16.5
        val filterViewHeight = 46
        imageView.snp.makeConstraints() { make ->
            make.top.equalToSuperview().offset(imageTopPadding)
            make.height.width.equalTo(imageHeight)
            make.centerX.equalToSuperview()
        }
        titleLabel.snp.makeConstraints() { make ->
            make.top.equalTo(imageView.snp.bottom).offset(imageBottomPadding)
            make.leading.trailing.equalToSuperview().inset(edgePadding)
            make.height.equalTo(titleHeight)
        }
        publisherLabel.snp.makeConstraints() { make ->
            make.top.equalTo(titleLabel.snp.bottom)
            make.leading.trailing.equalToSuperview().inset(edgePadding)
            make.height.equalTo(publisherHeight)
            make.bottom.lessThanOrEqualToSuperview().offset(collectionViewBottomPadding)
        }
        subscribeButton.snp.makeConstraints() { make ->
            make.top.equalTo(publisherLabel.snp.bottom).offset(subscribeButtonPadding)
            make.size.equalTo(subscribeButtonSize)
            make.centerX.equalToSuperview()
        }
        tagsCollectionView.snp.makeConstraints() { make ->
            make.top.equalTo(subscribeButton.snp.bottom).offset(subscribeButtonPadding)
            make.leading.trailing.equalToSuperview()
            make.bottom.equalTo(filterView.snp.top).inset(collectionViewBottomPadding)
        }
        filterView.snp.makeConstraints() { make ->
            make.height.equalTo(filterViewHeight)
            make.leading.trailing.bottom.equalToSuperview()
        }
    }
    override fun collectionViewNumberOfItemsInSection(collectionView: UICollectionView, section: Int): Int {
        return podcastGenres!!.count()
    }
    override fun collectionViewCellForItemAt(collectionView: UICollectionView, indexPath: IndexPath): UICollectionViewCell {
        val cell = collectionView.dequeueReusableCell(withReuseIdentifier = cellReuseId, indexPath) as PodcastTagsCollectionViewCell
        cell.tagLabel.text = podcastGenres!![indexPath.row]
        return cell
    }
}

