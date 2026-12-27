package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class HomeContinueListeningCollectionViewCell(frame: CGRect = CGRect.zero) : UICollectionViewCell(frame = frame) {
    lateinit var collectionView: UICollectionView
    val continueCvReuse = "continueListeningCvReuse"
    init {
        val collectionViewMinimumInteritemSpacing = 18.toFloat()
        val layout = UICollectionViewFlowLayout()
        layout.minimumInteritemSpacing = collectionViewMinimumInteritemSpacing
        layout.scrollDirection = UICollectionView.ScrollDirection.horizontal
        collectionView = UICollectionView(frame = CGRect.zero, collectionViewLayout = layout)
        collectionView.register(ContinueListeningCollectionViewCell::class, forCellWithReuseIdentifier = continueCvReuse)
        contentView.addSubview(collectionView)
        setUpConstraints()
    }
    fun setUpConstraints() {
        collectionView.snp.makeConstraints { make ->
            make.edges.equalTo(contentView)
        }
    }
}

