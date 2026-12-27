package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

fun Podcast.map(attributes: Map<String, String>, `for`: RSSPath) {
    val path = `for`
    when (path) {
        RSSPath.rssChannelItem -> {
            val episode = Episode(context = AppDelegate.appDelegate.dataController!!.managedObjectContext)
            var items = this.items?.array
            items = items?.plusElement(episode)
            setValue(NSOrderedSet(array = items ?: listOf()), forKey = "items")
        }
        RSSPath.rssChannelImage -> {
        }
        RSSPath.rssChannelSkipDays -> {
            if (this.rawSkipDays == null) {
                setValue(mutableListOf<String>(), forKey = "rawSkipDays")
            }
        }
        RSSPath.rssChannelSkipHours -> {
            if (this.skipHours == null) {
                setValue(mutableListOf<Long>(), forKey = "skipHours")
            }
        }
        RSSPath.rssChannelTextInput -> {
            if (this.textInput == null) {
                val textInput = TextInput(context = AppDelegate.appDelegate.dataController!!.managedObjectContext)
                setValue(textInput, forKey = "textInput")
            }
        }
        RSSPath.rssChannelCategory -> {
            if (this.categories == null) {
                setValue(mutableListOf<String>(), forKey = "categories")
            }
        }
        RSSPath.rssChannelItemCategory -> {
            val items = this.items?.array as? List<Episode>
            if (items?.lastOrNull()?.categories == null) {
                items?.lastOrNull()?.setValue(mutableListOf<String>(), forKey = "categories")
            }
        }
        RSSPath.rssChannelItemEnclosure -> {
            val items = this.items?.array as? List<Episode>
            if (items?.lastOrNull()?.enclosure == null) {
                val enclosure = Enclosure(from = attributes)
                items?.lastOrNull()?.setValue(enclosure, forKey = "enclosure")
            }
        }
        RSSPath.rssChannelItemGUID -> {
        }
        RSSPath.rssChannelItemSource -> {
            val items = this.items?.array as? List<Episode>
            if (items?.lastOrNull()?.source == null) {
                val itemSource = ItemSource(attributes = attributes)
                items?.lastOrNull()?.setValue(itemSource, forKey = "source")
            }
        }
        RSSPath.rssChannelItemContentEncoded -> {
        }
        RSSPath.rssChannelItunesAuthor, RSSPath.rssChannelItunesBlock, RSSPath.rssChannelItunesCategory, RSSPath.rssChannelItunesSubcategory, RSSPath.rssChannelItunesImage, RSSPath.rssChannelItunesExplicit, RSSPath.rssChannelItunesComplete, RSSPath.rssChannelItunesNewFeedURL, RSSPath.rssChannelItunesOwner, RSSPath.rssChannelItunesOwnerName, RSSPath.rssChannelItunesOwnerEmail, RSSPath.rssChannelItunesSubtitle, RSSPath.rssChannelItunesSummary, RSSPath.rssChannelItunesKeywords, RSSPath.rssChannelItunesType -> {
            if (this.iTunes == null) {
                this.iTunes = ITunesNamespace(context = AppDelegate.appDelegate.dataController!!.managedObjectContext)
            }
            when (path) {
                RSSPath.rssChannelItunesCategory -> {
                    if (this.iTunes?.categories == null) {
                        this.iTunes?.setValue(mutableListOf<ITunesCategory>(), forKey = "categories")
                    }
                    var categories = this.iTunes?.categories
                    categories = categories?.plusElement(ITunesCategory(attributes = attributes))
                    this.iTunes?.setValue(categories, forKey = "categories")
                }
                RSSPath.rssChannelItunesSubcategory -> {
                    this.iTunes?.categories?.lastOrNull()?.setValue(attributes["text"], forKey = "subcategory")
                }
                RSSPath.rssChannelItunesImage -> {
                    this.iTunes?.setValue(urlOrNull(attributes["href"] ?: ""), forKey = "image")
                }
                RSSPath.rssChannelItunesOwner -> {
                    if (this.iTunes?.owner == null) {
                        this.iTunes?.owner = ITunesOwner(context = AppDelegate.appDelegate.dataController!!.managedObjectContext)
                    }
                }
                else -> {
                }
            }
        }
        RSSPath.rssChannelItemItunesAuthor, RSSPath.rssChannelItemItunesBlock, RSSPath.rssChannelItemItunesDuration, RSSPath.rssChannelItemItunesImage, RSSPath.rssChannelItemItunesExplicit, RSSPath.rssChannelItemItunesIsClosedCaptioned, RSSPath.rssChannelItemItunesOrder, RSSPath.rssChannelItemItunesSubtitle, RSSPath.rssChannelItemItunesSummary, RSSPath.rssChannelItemItunesKeywords -> {
            val items = this.items?.array as? List<Episode>
            if (items?.lastOrNull()?.iTunes == null) {
                items?.lastOrNull()?.iTunes = ITunesNamespace(context = AppDelegate.appDelegate.dataController!!.managedObjectContext)
            }
            when (path) {
                RSSPath.rssChannelItemItunesImage -> {
                    val items = this.items?.array as? List<Episode>
                    items?.lastOrNull()?.iTunes?.setValue(urlOrNull(attributes["href"] ?: ""), forKey = "image")
                }
                else -> {
                }
            }
        }
        else -> {
        }
    }
}

