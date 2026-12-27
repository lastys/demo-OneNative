package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class MainSearchViewController  : ViewController(), SearchTableViewDelegate, UISearchBarDelegate {
    var searchController: UISearchController? = null
    lateinit var searchResultsTableView: UITableView
    lateinit var tableViewData: MainSearchDataSourceDelegate
    var searchDelayTimer: SwiftTimer? = null
    var searchText: String = ""
    lateinit var discoverContainerView: UIView
    lateinit var discoverVC: DiscoverViewController
    val podcastCellReuseId = PodcastTableViewCell.cellReuseId
    override fun viewDidLoad() {
        super.viewDidLoad()
        navigationItem.title = "Search"
        searchController = UISearchController(searchResultsController = null)
        searchController!!.hidesNavigationBarDuringPresentation = false
        searchController!!.obscuresBackgroundDuringPresentation = false
        searchController!!.searchBar.placeholder = "Search"
        searchController!!.searchBar.barStyle = UIBarStyle.black
        searchController!!.searchBar.delegate = this
        navigationItem.hidesSearchBarWhenScrolling = false
        definesPresentationContext = true
        val searchField = searchController?.searchBar?.searchTextField
        searchField?.textColor = UIColor.white
        searchField?.backgroundColor = UIColor(red = 0.09749762056, green = 0.09749762056, blue = 0.09749762056, alpha = 1)
        searchController?.searchBar?.barTintColor = UIColor.black
        searchController?.searchBar?.barStyle = UIBarStyle.black
        searchController?.searchBar?.tintColor = UIColor.white
        navigationItem.titleView = searchController!!.searchBar
        tableViewData = MainSearchDataSourceDelegate()
        tableViewData.delegate = this
        searchResultsTableView = UITableView(frame = CGRect.zero, style = UITableView.Style.plain)
        searchResultsTableView.dataSource = tableViewData
        searchResultsTableView.delegate = tableViewData
        searchResultsTableView.register(PodcastTableViewCell::class, forCellReuseIdentifier = podcastCellReuseId)
        view.addSubview(searchResultsTableView)
        discoverContainerView = UIView()
        discoverContainerView.isUserInteractionEnabled = true
        view.addSubview(discoverContainerView)
        discoverVC = DiscoverViewController()
        addChild(discoverVC)
        discoverContainerView.addSubview(discoverVC.view)
        setUpConstraints()
    }
    fun setUpConstraints() {
        searchResultsTableView.snp.makeConstraints { make ->
            make.top.equalTo(view.safeAreaLayoutGuide)
            make.leading.trailing.bottom.equalToSuperview()
        }
        discoverContainerView.snp.makeConstraints { make ->
            make.edges.equalTo(searchResultsTableView)
        }
        discoverVC.view.snp.makeConstraints { make ->
            make.edges.equalToSuperview()
        }
    }
    override fun viewWillAppear(animated: Boolean) {
        super.viewWillAppear(animated)
        navigationController?.navigationBar?.prefersLargeTitles = false
        navigationItem.backBarButtonItem = UIBarButtonItem(title = "", style = UIBarButtonItem.Style.plain, target = null, action = null)
        searchController!!.searchBar.delegate = this
    }
    override fun refreshController() {
        searchResultsTableView.reloadData()
        searchResultsTableView.layoutIfNeeded()
    }
    override fun didPress(partialPodcast: PartialPodcast) {
        val podcastDetailVC = PodcastDetailViewController(partialPodcast = partialPodcast)
        navigationController?.pushViewController(podcastDetailVC, animated = true)
    }
    override fun searchBarCancelButtonClicked(searchBar: UISearchBar) {
        discoverContainerView.isHidden = false
    }
    override fun searchBarTextDidBeginEditing(searchBar: UISearchBar) {
        discoverContainerView.isHidden = true
    }
    override fun searchBarSearchButtonClicked(searchBar: UISearchBar) {
        val searchText = searchController!!.searchBar.text ?: return
        tableViewData.fetchData(query = searchText)
    }
}

interface SearchTableViewDelegate {
    fun refreshController()
    fun didPress(partialPodcast: PartialPodcast)
}

