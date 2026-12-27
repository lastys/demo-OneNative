package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class PodcastDetailViewController(var partialPodcast: PartialPodcast) : ViewController(), EpisodeFilterDelegate, UITableViewDataSource, UITableViewDelegate {
    var podcast: Podcast? = null
    lateinit var stickyNavBar: MiniNavigationBar
    lateinit var backgroundImage: UIImageView
    lateinit var gradientLayer: CAGradientLayer
    lateinit var headerView: PodcastDetailHeaderView
    lateinit var episodeTableView: UITableView
    var episodesToDisplay: List<Episode>? = null
    val episodeCellReuseIdentifer = "episodeCell"
    init { }
    override fun viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.black
        navBarType = NavBarType.hidden
        stickyNavBar = MiniNavigationBar()
        stickyNavBar.isHidden = true
        stickyNavBar.titleLabel.text = partialPodcast.collectionName
        stickyNavBar.subtitleLabel.text = partialPodcast.artistName
        backgroundImage = UIImageView()
        backgroundImage.clipsToBounds = true
        backgroundImage.contentMode = UIView.ContentMode.scaleAspectFill
        gradientLayer = CAGradientLayer()
        gradientLayer.colors = listOf(UIColor(red = 51 / 255.0, green = 51 / 255.0, blue = 51 / 255.0, alpha = 0.9).cgColor, UIColor.black.cgColor)
        gradientLayer.locations = listOf(0.0, 0.9)
        backgroundImage.layer.insertSublayer(gradientLayer!!, at = 0)
        headerView = PodcastDetailHeaderView(frame = CGRect.zero)
        backgroundImage.setRemoteImage(with = partialPodcast.artworkUrl600 ?: partialPodcast.artworkUrl100) { image, _, _, _ ->
            this.stickyNavBar.backgroundImage.image = image
            this.headerView.imageView.image = image
        }
        headerView.titleLabel.text = partialPodcast.collectionName
        headerView.publisherLabel.text = partialPodcast.artistName
        headerView.podcastGenres = partialPodcast.genres
        headerView.filterView.delegate = this
        episodeTableView = UITableView()
        episodeTableView.backgroundColor = UIColor.clear
        episodeTableView.insetsContentViewsToSafeArea = false
        episodeTableView.contentInsetAdjustmentBehavior = UIScrollView.ContentInsetAdjustmentBehavior.never
        episodeTableView.showsVerticalScrollIndicator = false
        episodeTableView.delegate = this
        episodeTableView.dataSource = this
        episodeTableView.rowHeight = UITableView.automaticDimension
        episodeTableView.tableHeaderView = headerView
        episodeTableView.register(EpisodeTableViewCell::class, forCellReuseIdentifier = episodeCellReuseIdentifer)
        view.addSubview(backgroundImage)
        view.addSubview(episodeTableView)
        view.addSubview(stickyNavBar)
        setUpConstraints()
    }
    override fun viewDidAppear(animated: Boolean) {
        super.viewDidAppear(animated)
        Podcast.loadFull(from = this.partialPodcast, success = { podcast ->
            this.podcast = podcast
            this.episodesToDisplay = podcast.items?.array as? List<Episode>
            this.episodeTableView.reloadData()
        }, failure = { error ->

            println(error)
        })
    }
    fun setUpConstraints() {
        val headerViewHeight: CGFloat = 375f + UIApplication.shared.statusBarFrame.height
        stickyNavBar.snp.makeConstraints() { make ->
            make.top.leading.trailing.equalToSuperview()
            make.height.equalTo(MiniNavigationBar.height)
        }
        backgroundImage.snp.makeConstraints() { make ->
            make.top.leading.trailing.equalToSuperview()
            make.height.equalTo(headerViewHeight)
        }
        headerView.snp.makeConstraints() { make ->
            make.top.leading.trailing.equalToSuperview()
            make.height.equalTo(headerViewHeight)
            make.width.equalTo(view.safeAreaLayoutGuide)
        }
        episodeTableView.snp.makeConstraints() { make ->
            make.leading.trailing.bottom.equalToSuperview()
            make.top.equalTo(view.snp.top)
        }
        episodeTableView.tableHeaderView?.layoutIfNeeded()
        stickyNavBar.layoutIfNeeded()
    }
    override fun viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        gradientLayer.frame = backgroundImage.bounds
        stickyNavBar.gradientLayer?.frame = stickyNavBar.backgroundImage.bounds
    }
    override fun filterEpisodes(by: FilterType) {
        when (by) {
            FilterType.newest -> {
                episodesToDisplay = episodesToDisplay?.sortedWith { e1, e2 -> if (e1.pubDate?.compare(e2.pubDate ?: Date()) == ComparisonResult.orderedDescending) -1 else if (e2.pubDate?.compare(e1.pubDate ?: Date()) == ComparisonResult.orderedDescending) 1 else 0 }
            }
            FilterType.oldest -> {
                episodesToDisplay = episodesToDisplay?.sortedWith { e1, e2 -> if (e1.pubDate?.compare(e2.pubDate ?: Date()) == ComparisonResult.orderedAscending) -1 else if (e2.pubDate?.compare(e1.pubDate ?: Date()) == ComparisonResult.orderedAscending) 1 else 0 }
            }
            FilterType.popular, FilterType.unlistened -> {
            }
        }
        episodeTableView.reloadData()
    }
    override fun tableViewNumberOfRowsInSection(tableView: UITableView, section: Int): Int {
        return episodesToDisplay?.count() ?: 0
    }
    override fun tableViewCellForRowAt(tableView: UITableView, indexPath: IndexPath): UITableViewCell {
        val episode = episodesToDisplay?.get(indexPath.row) ?: return UITableViewCell()
        // swiftlint:disable:next force_cast
        val cell = tableView.dequeueReusableCell(withIdentifier = episodeCellReuseIdentifer, indexPath) as EpisodeTableViewCell
        cell.episodeNameLabel.text = episode.title ?: ""
        val dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "MMM dd, YYYY"
        if (episode.pubDate != null) {
            val date = episode.pubDate!!
            cell.dateTimeLabel.text = dateFormatter.string(from = date)
        } else {
            cell.dateTimeLabel.text = ""
        }
        cell.episodeDescriptionLabel.text = episode.descriptionText
        return cell
    }
    override fun tableViewDidSelectRowAt(tableView: UITableView, indexPath: IndexPath) {
        tableView.deselectRow(at = indexPath, animated = true)
        val episode = episodesToDisplay?.get(indexPath.row) ?: return
        val player = PlayerViewController()
        player.play(episode)
        navigationController?.pushViewController(player, animated = true)
    }
    override fun tableViewHeightForRowAt(tableView: UITableView, indexPath: IndexPath): Float {
        return UITableView.automaticDimension
    }
    override fun scrollViewDidScroll(scrollView: UIScrollView) {
        super<ViewController>.scrollViewDidScroll(scrollView)
        val barScrollOffset: Float = 115.0f
        val shadowScrollOffset: Float = 257.0f
        if (scrollView.contentOffset.y > barScrollOffset) {
            stickyNavBar.isHidden = false
        } else {
            stickyNavBar.isHidden = true
        }
        if (scrollView.contentOffset.y > shadowScrollOffset) {
            stickyNavBar.layer.shadowOpacity = 0.8f
        } else {
            stickyNavBar.layer.shadowOpacity = 0.0f
        }
    }
}

