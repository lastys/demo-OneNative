package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class HomeViewController  : ViewController(), UICollectionViewDelegate, UICollectionViewDelegateFlowLayout, UICollectionViewDataSource {
    val dummyContinue1 = DummyPodcastSeries(
            image = UIImage(named = "series_img_1")!!,
            podcastTitle = "Spec",
            episodeTitle = "110: Asking All the Questions",
            date = "September 13, 2018",
            duration = 58,
            timeLeft = 10,
            isNew = true)
    val dummyContinue2 = DummyPodcastSeries(
        image = UIImage(named = "series_img_2")!!,
        podcastTitle = "Spec",
        episodeTitle = "Dummy Podcast 2",
        date = "November 1st, 2018",
        duration = 10,
        timeLeft = 29)
    var continuePodcasts: MutableList<DummyPodcastSeries> = mutableListOf()
        set(value) {
            field = value
            continuePodcastsDidSet()
        }
    private fun continuePodcastsDidSet() {
        val cv = view.viewWithTag(HomeSubsection.continueListening.tag) as? UICollectionView
        if (cv == null) {
            return
        }
        cv.reloadData()
    }
    var favoritePodcasts: MutableList<DummyPodcastSeries> = mutableListOf()
        set(value) {
            field = value
            favoritePodcastsDidSet()
        }
    private fun favoritePodcastsDidSet() {
        val cv = view.viewWithTag(HomeSubsection.yourFavorites.tag) as? UICollectionView
        if (cv == null) {
            return
        }
        cv.reloadData()
    }
    var browsePodcasts: MutableList<DummyPodcastSeries> = mutableListOf()
        set(value) {
            field = value
            browsePodcastsDidSet()
        }
    private fun browsePodcastsDidSet() {
        val cv = view.viewWithTag(HomeSubsection.browseTopics.tag) as? UICollectionView
        if (cv == null) {
            return
        }
        cv.reloadData()
    }
    var subscriptions: MutableList<DummyPodcastSeries> = mutableListOf()
    lateinit var homeCollectionView: UICollectionView
    val homeContinueCvReuse = "homeContinueCvReuse"
    val continueCvReuse = "continueListeningCvReuse"
    val homeGridCvReuse = "homeGridCvReuse"
    val gridCvReuse = "gridCvReuse"
    val homeHeaderReuse = "homeHeaderReuse"
    val minimumInteritemSpacing: Float = 8.0f
    val sideInset: Float = 22.0f
    fun isLastSection(section: Int): Boolean {
        return section == HomeSubsection.allCases.count()
    }
    fun prepareDummy() {
        continuePodcasts.add(dummyContinue1)
        continuePodcasts.add(dummyContinue2)
        favoritePodcasts.add(dummyContinue1)
        favoritePodcasts.add(dummyContinue2)
        browsePodcasts.add(dummyContinue1)
        browsePodcasts.add(dummyContinue2)
        browsePodcasts.add(dummyContinue1)
        browsePodcasts.add(dummyContinue2)
        browsePodcasts.add(dummyContinue1)
        browsePodcasts.add(dummyContinue2)
        subscriptions.add(dummyContinue1)
        subscriptions.add(dummyContinue2)
        subscriptions.add(dummyContinue1)
        subscriptions.add(dummyContinue2)
        subscriptions.add(dummyContinue1)
        subscriptions.add(dummyContinue2)
    }
    override fun viewDidLoad() {
        super.viewDidLoad()
        navigationItem.title = "Home"
        view.backgroundColor = UIColor.black
        val addBarButtonItem = UIBarButtonItem(barButtonSystemItem = UIBarButtonItem.SystemItem.add, target = this, action = { this.didPressAdd() })
        navigationItem.rightBarButtonItems = listOf(addBarButtonItem)
        val headerSize = CGSize(width = view.frame.size.width, height = 61)
        val layout = UICollectionViewFlowLayout()
        layout.scrollDirection = UICollectionView.ScrollDirection.vertical
        layout.headerReferenceSize = headerSize
        layout.minimumInteritemSpacing = minimumInteritemSpacing
        homeCollectionView = UICollectionView(frame = CGRect.zero, collectionViewLayout = layout)
        homeCollectionView.delegate = this
        homeCollectionView.dataSource = this
        homeCollectionView.backgroundColor = UIColor.black
        homeCollectionView.showsVerticalScrollIndicator = false
        homeCollectionView.showsHorizontalScrollIndicator = false
        view.addSubview(homeCollectionView)
        homeCollectionView.register(HomePodcastGridCollectionViewCell::class, forCellWithReuseIdentifier = homeGridCvReuse)
        homeCollectionView.register(HomeContinueListeningCollectionViewCell::class, forCellWithReuseIdentifier = homeContinueCvReuse)
        homeCollectionView.register(PodcastGridCollectionViewCell::class, forCellWithReuseIdentifier = gridCvReuse)
        homeCollectionView.register(HomeCollectionViewHeader::class, forSupplementaryViewOfKind = UICollectionView.elementKindSectionHeader, withReuseIdentifier = homeHeaderReuse)
        mainScrollView = homeCollectionView
        prepareDummy()
        setUpConstraints()
    }
    fun setUpConstraints() {
        homeCollectionView.snp.makeConstraints { make ->
            make.edges.equalToSuperview()
        }
    }
    fun didPressAdd() {
        this.navigationController?.pushViewController(MainSearchViewController(), animated = true)
    }
    override fun collectionViewDidSelectItemAt(collectionView: UICollectionView, indexPath: IndexPath) {
        val type = HomeSubsection.homeSubsection(`for` = HomeSubsection.IdentifierType.tag, value = collectionView.tag)!!
        when (type) {
            HomeSubsection.continueListening -> {
            }
            HomeSubsection.yourFavorites -> {
            }
            HomeSubsection.browseTopics -> {
            }
        }
    }
    override fun collectionViewLayoutSizeForItemAt(collectionView: UICollectionView, collectionViewLayout: UICollectionViewLayout, indexPath: IndexPath): CGSize {
        val totalMargins = view.safeAreaInsets.left + view.safeAreaInsets.right + sideInset * 2
        val width = (view.frame.width - totalMargins - minimumInteritemSpacing * 2) / 3
        val gridItemSize = CGSize(width = width, height = width)
        val continueListeningItemSize = CGSize(width = 310, height = 108)
        val fullWidthCvItemSize = CGSize(width = view.frame.size.width, height = 108)
        if (collectionView == homeCollectionView) {
            if (isLastSection(indexPath.section)) {
                return gridItemSize
            } else {
                return fullWidthCvItemSize
            }
        }
        run {
            val subsection = HomeSubsection.homeSubsection(`for` = HomeSubsection.IdentifierType.tag, value = collectionView.tag)
            if (subsection != null) {
                when (subsection) {
                    HomeSubsection.yourFavorites, HomeSubsection.browseTopics -> {
                        return gridItemSize
                    }
                    HomeSubsection.continueListening -> {
                        return continueListeningItemSize
                    }
                }
            }
        }
        return CGSize.zero
    }
    override fun collectionViewLayoutInsetForSectionAt(collectionView: UICollectionView, collectionViewLayout: UICollectionViewLayout, section: Int): UIEdgeInsets {
        val collectionViewSideInset = UIEdgeInsets(top = 0, left = sideInset, bottom = 0, right = sideInset)
        if (collectionView == homeCollectionView && isLastSection(section) || HomeSubsection.homeSubsection(`for` = HomeSubsection.IdentifierType.tag, value = collectionView.tag) != null) {
            return collectionViewSideInset
        }
        return UIEdgeInsets.zero
    }
    override fun numberOfSections(`in`: UICollectionView): Int {
        val collectionView = `in`
        if (collectionView == homeCollectionView) {
                    return HomeSubsection.allCases.count() + 1 //+1 accounts for the last section for subscriptions
                }
                return 1 //All of the sub-collection-views have a single section
    }
    override fun collectionViewNumberOfItemsInSection(collectionView: UICollectionView, section: Int): Int {
        if (collectionView == homeCollectionView) {
            if (isLastSection(section)) {
                return subscriptions.count
            }
            return 1
        }
        val type = HomeSubsection.homeSubsection(`for` = HomeSubsection.IdentifierType.tag, value = collectionView.tag)!!
        when (type) {
            HomeSubsection.continueListening -> {
                return continuePodcasts.count
            }
            HomeSubsection.yourFavorites -> {
                return favoritePodcasts.count
            }
            HomeSubsection.browseTopics -> {
                return browsePodcasts.count
            }
        }
    }
    override fun collectionViewCellForItemAt(collectionView: UICollectionView, indexPath: IndexPath): UICollectionViewCell {
        if (collectionView == homeCollectionView) {
            val sectionType = HomeSubsection.homeSubsection(`for` = HomeSubsection.IdentifierType.homeCollectionViewSection, value = indexPath.section)
            if (sectionType == null) {
                val cell = collectionView.dequeueReusableCell(withReuseIdentifier = gridCvReuse, `for` = indexPath) as PodcastGridCollectionViewCell
                val subscriptionsDummy = subscriptions[indexPath.item]
                cell.seriesImageView.image = subscriptionsDummy.image
                cell.newStickerView.isHidden = !subscriptionsDummy.isNew
                return cell
            }
            val cvTag = sectionType.tag
            when (sectionType) {
                HomeSubsection.continueListening -> {
                    val cell = collectionView.dequeueReusableCell(withReuseIdentifier = homeContinueCvReuse, `for` = indexPath) as HomeContinueListeningCollectionViewCell
                    cell.collectionView.delegate = this
                    cell.collectionView.dataSource = this
                    cell.collectionView.tag = cvTag
                    cell.collectionView.reloadData()
                    return cell
                }
                HomeSubsection.yourFavorites, HomeSubsection.browseTopics -> {
                    val cell = collectionView.dequeueReusableCell(withReuseIdentifier = homeGridCvReuse, `for` = indexPath) as HomePodcastGridCollectionViewCell
                    cell.collectionView.delegate = this
                    cell.collectionView.dataSource = this
                    cell.collectionView.tag = cvTag
                    cell.collectionView.reloadData()
                    return cell
                }
            }
        }
        val type = HomeSubsection.homeSubsection(`for` = HomeSubsection.IdentifierType.tag, value = collectionView.tag)!!
        when (type) {
            HomeSubsection.continueListening -> {
                val continueDummy = continuePodcasts[indexPath.item]
                val cell = collectionView.dequeueReusableCell(withReuseIdentifier = continueCvReuse, `for` = indexPath) as ContinueListeningCollectionViewCell
                cell.podcastImageView.image = continueDummy.image
                cell.podcastLabel.text = continueDummy.podcastTitle
                cell.titleLabel.text = continueDummy.episodeTitle
                cell.detailLabel.text = "${continueDummy.date} · ${continueDummy.duration} min"
                cell.timeLeftLabel.text = "${continueDummy.timeLeft} minutes left"
                return cell
            }
            HomeSubsection.yourFavorites -> {
                val favoritesDummy = favoritePodcasts[indexPath.item]
                val cell = collectionView.dequeueReusableCell(withReuseIdentifier = gridCvReuse, `for` = indexPath) as PodcastGridCollectionViewCell
                cell.seriesImageView.image = favoritesDummy.image
                cell.newStickerView.isHidden = !favoritesDummy.isNew
                return cell
            }
            HomeSubsection.browseTopics -> {
                val browseDummy = browsePodcasts[indexPath.item]
                val cell = collectionView.dequeueReusableCell(withReuseIdentifier = gridCvReuse, `for` = indexPath) as PodcastGridCollectionViewCell
                cell.seriesImageView.image = browseDummy.image
                cell.newStickerView.isHidden = !browseDummy.isNew
                return cell
            }
        }
    }
    override fun collectionViewViewForSupplementaryElementOfKindAt(collectionView: UICollectionView, kind: String, indexPath: IndexPath): UICollectionReusableView {
        when (kind) {
            "UICollectionElementKindSectionHeader" -> {
                val header = collectionView.dequeueReusableSupplementaryView(ofKind = kind, withReuseIdentifier = homeHeaderReuse, `for` = indexPath) as HomeCollectionViewHeader
                if (isLastSection(indexPath.section)) {
                    header.headerTitleLabel.text = "Subscriptions"
                } else {
                    header.headerTitleLabel.text = HomeSubsection.allCases[indexPath.section].rawValue
                }
                return header
            }
            else -> {
                return UICollectionReusableView()
            }
        }
    }
}

enum class HomeSubsection(val rawValue: String) {
    continueListening("Continue Listening"),
    yourFavorites("Your Favorites"),
    browseTopics("Browse Topics");

    val tag: Int
        get() {
            return when (this) {
                HomeSubsection.continueListening -> 100
                HomeSubsection.yourFavorites -> 101
                HomeSubsection.browseTopics -> 102
            }
        }
    val homeCollectionViewSection: Int?
        get() {
            return when (this) {
                HomeSubsection.continueListening -> 0
                HomeSubsection.yourFavorites -> 1
                HomeSubsection.browseTopics -> 2
            }
        }
    enum class IdentifierType {
        tag,
        homeCollectionViewSection
    }
    companion object {
        fun homeSubsection(`for`: IdentifierType, value: Int): HomeSubsection? {
            val identifier = `for`
            var section: Int = value
                    if (identifier == IdentifierType.tag) {
                        section = value - 100
                    }
            return when (section) {
                0 -> HomeSubsection.continueListening //100
                1 -> HomeSubsection.yourFavorites //102
                2 -> HomeSubsection.browseTopics //103
                else -> null
            }
        }
        val allCases: List<HomeSubsection> get() = entries.toList()
    }
}

