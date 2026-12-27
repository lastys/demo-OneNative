package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class DiscoverTopicsViewController  : ViewController(), UICollectionViewDataSource, UICollectionViewDelegate {
    lateinit var topicsCollectionView: UICollectionView
    val minimumInteritemSpacing: Float = 20.0f
    val collectionViewInsets = UIEdgeInsets(top = 23, left = 40, bottom = 23, right = 40)
    val reuseIdentifier = "CollectionViewCell"
    override fun viewDidLoad() {
        super.viewDidLoad()
        navBarType = NavBarType.custom
        customNavBar?.title = "10-15 Minutes"
        customNavBar?.subtitle = "Gotta Go ASAP"
        customNavBar?.barColor = UIColor.red
        customNavBar?.isTranslucent = true
        view.backgroundColor = UIColor.gray
        val layout = UICollectionViewFlowLayout()
        layout.scrollDirection = UICollectionView.ScrollDirection.vertical
        layout.minimumInteritemSpacing = minimumInteritemSpacing
        layout.minimumLineSpacing = minimumInteritemSpacing
        val cellWidth = (view.frame.width - collectionViewInsets.left - collectionViewInsets.right - minimumInteritemSpacing) / 2
        layout.itemSize = CGSize(width = cellWidth, height = cellWidth)
        layout.sectionInset = collectionViewInsets
        topicsCollectionView = UICollectionView(frame = CGRect.zero, collectionViewLayout = layout)
        topicsCollectionView.delegate = this
        topicsCollectionView.dataSource = this
        topicsCollectionView.backgroundColor = UIColor.black
        topicsCollectionView.showsVerticalScrollIndicator = false
        topicsCollectionView.showsHorizontalScrollIndicator = false
        topicsCollectionView.register(TopicsGridCollectionViewCell::class, forCellWithReuseIdentifier = reuseIdentifier)
        view.addSubview(topicsCollectionView)
        mainScrollView = topicsCollectionView
        setUpConstraints()
    }
    fun setUpConstraints() {
        topicsCollectionView.snp.makeConstraints { make ->
            make.edges.equalToSuperview()
        }
    }
    override fun collectionViewNumberOfItemsInSection(collectionView: UICollectionView, section: Int): Int {
        return 50
    }
    override fun collectionViewCellForItemAt(collectionView: UICollectionView, indexPath: IndexPath): UICollectionViewCell {
        val cell = collectionView.dequeueReusableCell(withReuseIdentifier = reuseIdentifier, indexPath) as TopicsGridCollectionViewCell
        cell.topicLabel.text = "News & Politics"
        cell.backgroundColor = cell.backgroundColors[indexPath.row % 4]
        cell.backgroundTileImageView.image = UIImage(named = "news_tile")!!
        return cell
    }
}

