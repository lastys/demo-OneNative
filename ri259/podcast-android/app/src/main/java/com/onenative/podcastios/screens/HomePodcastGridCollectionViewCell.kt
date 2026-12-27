package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class HomePodcastGridCollectionViewCell(frame: CGRect = CGRect.zero) : UICollectionViewCell(frame = frame) {
    lateinit var collectionView: UICollectionView
    val seriesGridReuse = "gridCvReuse"
    init {
        val collectionViewMinimumInteritemSpacing = 12.toFloat()
        val layout = UICollectionViewFlowLayout()
        layout.minimumInteritemSpacing = collectionViewMinimumInteritemSpacing
        layout.scrollDirection = UICollectionView.ScrollDirection.horizontal
        collectionView = UICollectionView(frame = CGRect.zero, collectionViewLayout = layout)
        collectionView.register(PodcastGridCollectionViewCell::class, forCellWithReuseIdentifier = seriesGridReuse)
        contentView.addSubview(collectionView)
        setUpConstraints()
    }
    fun setUpConstraints() {
        collectionView.snp.makeConstraints { make ->
            make.edges.equalTo(contentView)
        }
    }
}

