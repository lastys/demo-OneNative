package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

fun Podcast.map(string: String, `for`: RSSPath) {
    val path = `for`
    when (path) {
        RSSPath.rssChannelTitle -> {
            setValue(this.title?.appending(string) ?: string, forKey = "title")
        }
        RSSPath.rssChannelLink -> {
            setValue(this.link?.appending(string) ?: string, forKey = "link")
        }
        RSSPath.rssChannelDescription -> {
            setValue(this.descriptionText?.appending(string) ?: string, forKey = "descriptionText")
        }
        RSSPath.rssChannelLanguage -> {
            setValue(this.language?.appending(string) ?: string, forKey = "language")
        }
        RSSPath.rssChannelCopyright -> {
            setValue(this.copyright?.appending(string) ?: string, forKey = "copyright")
        }
        RSSPath.rssChannelManagingEditor -> {
            setValue(this.managingEditor?.appending(string), forKey = "managingEditor")
        }
        RSSPath.rssChannelWebMaster -> {
            setValue(this.webMaster?.appending(string) ?: string, forKey = "webMaster")
        }
        RSSPath.rssChannelPubDate -> {
            setValue(string.toPermissiveDate()!!, forKey = "pubDate")
        }
        RSSPath.rssChannelLastBuildDate -> {
            setValue(string.toPermissiveDate()!!, forKey = "lastBuildDate")
        }
        RSSPath.rssChannelCategory -> {
            this.categories = this.categories?.plusElement(string)
        }
        RSSPath.rssChannelGenerator -> {
            setValue(this.generator?.appending(string) ?: string, forKey = "generator")
        }
        RSSPath.rssChannelDocs -> {
            setValue(this.docs?.appending(string) ?: string, forKey = "docs")
        }
        RSSPath.rssChannelRating -> {
            setValue(this.rating?.appending(string) ?: string, forKey = "rating")
        }
        RSSPath.rssChannelTTL -> {
            setValue(string.toLongOrNull(), forKey = "ttl")
        }
        RSSPath.rssChannelImageURL -> {
            setValue(URL(string = string), forKey = "image")
        }
        RSSPath.rssChannelTextInputTitle -> {
            this.textInput?.setValue(this.textInput?.title?.appending(string) ?: string, forKey = "title")
        }
        RSSPath.rssChannelTextInputDescription -> {
            this.textInput?.setValue(this.textInput?.descriptionText?.appending(string) ?: string, forKey = "descriptionText")
        }
        RSSPath.rssChannelTextInputName -> {
            this.textInput?.setValue(this.textInput?.name?.appending(string) ?: string, forKey = "name")
        }
        RSSPath.rssChannelTextInputLink -> {
            this.textInput?.setValue(this.textInput?.link?.appending(string) ?: string, forKey = "link")
        }
        RSSPath.rssChannelSkipHoursHour -> {
            val hour = string.toLongOrNull() ?: return
            if (!((hour in 0..23))) { return }
            var skipHours = this.skipHours
            skipHours = skipHours?.plusElement(hour)
            setValue(skipHours ?: emptyList<Any>(), forKey = "skipHours")
        }
        RSSPath.rssChannelSkipDaysDay -> {
            this.rawSkipDays = this.rawSkipDays?.plusElement(string)
        }
        RSSPath.rssChannelItemTitle -> {
            val items = this.items?.array as? List<Episode>
            items?.lastOrNull()?.setValue(items?.lastOrNull()?.title?.appending(string) ?: string, forKey = "title")
        }
        RSSPath.rssChannelItemLink -> {
            val items = this.items?.array as? List<Episode>
            items?.lastOrNull()?.setValue(items?.lastOrNull()?.link?.appending(string) ?: string, forKey = "link")
        }
        RSSPath.rssChannelItemDescription -> {
            val items = this.items?.array as? List<Episode>
            items?.lastOrNull()?.setValue(items?.lastOrNull()?.descriptionText?.appending(string) ?: string, forKey = "descriptionText")
        }
        RSSPath.rssChannelItemAuthor -> {
            val items = this.items?.array as? List<Episode>
            items?.lastOrNull()?.setValue(items?.lastOrNull()?.author?.appending(string) ?: string, forKey = "author")
        }
        RSSPath.rssChannelItemCategory -> {
            val items = this.items?.array as? List<Episode>
            var categories = items?.lastOrNull()?.categories
            categories = categories?.plusElement(string)
            items?.lastOrNull()?.setValue(categories, forKey = "categories")
        }
        RSSPath.rssChannelItemComments -> {
            val items = this.items?.array as? List<Episode>
            items?.lastOrNull()?.setValue(items?.lastOrNull()?.comments?.appending(string) ?: string, forKey = "comments")
        }
        RSSPath.rssChannelItemGUID -> {
            val items = this.items?.array as? List<Episode>
            items?.lastOrNull()?.setValue(string, forKey = "guid")
        }
        RSSPath.rssChannelItemPubDate -> {
            val items = this.items?.array as? List<Episode>
            items?.lastOrNull()?.setValue(string.toPermissiveDate() ?: Date(), forKey = "pubDate")
        }
        RSSPath.rssChannelItemSource -> {
            val items = this.items?.array as? List<Episode>
            items?.lastOrNull()?.source?.setValue(items?.lastOrNull()?.source?.value?.appending(string) ?: string, forKey = "value")
        }
        RSSPath.rssChannelItemContentEncoded -> {
            val items = this.items?.array as? List<Episode>
            items?.lastOrNull()?.setValue(string, forKey = "content")
        }
        RSSPath.rssChannelItunesAuthor -> {
            this.iTunes?.setValue(this.iTunes?.author?.appending(string) ?: string, forKey = "author")
        }
        RSSPath.rssChannelItunesBlock -> {
            this.iTunes?.setValue(this.iTunes?.block?.appending(string) ?: string, forKey = "block")
        }
        RSSPath.rssChannelItunesExplicit -> {
            this.iTunes?.setValue(string.toBool() || string.lowercase() == "explicit", forKey = "explicit")
        }
        RSSPath.rssChannelItunesComplete -> {
            this.iTunes?.setValue(this.iTunes?.complete?.appending(string) ?: string, forKey = "complete")
        }
        RSSPath.rssChannelItunesNewFeedURL -> {
            this.iTunes?.setValue(this.iTunes?.newFeedUrl?.appending(string) ?: string, forKey = "newFeedUrl")
        }
        RSSPath.rssChannelItunesOwnerName -> {
            this.iTunes?.owner?.setValue(this.iTunes?.owner?.name?.appending(string) ?: string, forKey = "name")
        }
        RSSPath.rssChannelItunesOwnerEmail -> {
            this.iTunes?.owner?.setValue(this.iTunes?.owner?.email?.appending(string) ?: string, forKey = "email")
        }
        RSSPath.rssChannelItunesSubtitle -> {
            this.iTunes?.setValue(this.iTunes?.subtitle?.appending(string) ?: string, forKey = "subtitle")
        }
        RSSPath.rssChannelItunesSummary -> {
            this.iTunes?.setValue(this.iTunes?.summary?.appending(string) ?: string, forKey = "summary")
        }
        RSSPath.rssChannelItunesKeywords -> {
            this.iTunes?.setValue(this.iTunes?.keywords?.appending(string) ?: string, forKey = "keywords")
        }
        RSSPath.rssChannelItunesType -> {
            this.iTunes?.setValue(string, forKey = "podcastType")
        }
        RSSPath.rssChannelItemItunesAuthor -> {
            val items = this.items?.array as? List<Episode>
            items?.lastOrNull()?.iTunes?.setValue(items?.lastOrNull()?.iTunes?.author?.appending(string) ?: string, forKey = "author")
        }
        RSSPath.rssChannelItemItunesBlock -> {
            val items = this.items?.array as? List<Episode>
            items?.lastOrNull()?.iTunes?.setValue(items?.lastOrNull()?.iTunes?.block?.appending(string) ?: string, forKey = "block")
        }
        RSSPath.rssChannelItemItunesDuration -> {
            val items = this.items?.array as? List<Episode>
            items?.lastOrNull()?.iTunes?.setValue(string.toDuration() ?: 0, forKey = "duration")
        }
        RSSPath.rssChannelItemItunesExplicit -> {
            this.iTunes?.setValue(string.toBool() || string.lowercase() == "explicit", forKey = "explicit")
        }
        RSSPath.rssChannelItemItunesIsClosedCaptioned -> {
            val items = this.items?.array as? List<Episode>
            items?.lastOrNull()?.iTunes?.setValue(string.lowercase() == "yes", forKey = "isClosedCaptioned")
        }
        RSSPath.rssChannelItemItunesSubtitle -> {
            val items = this.items?.array as? List<Episode>
            items?.lastOrNull()?.iTunes?.setValue(items?.lastOrNull()?.iTunes?.subtitle?.appending(string) ?: string, forKey = "subtitle")
        }
        RSSPath.rssChannelItemItunesSummary -> {
            val items = this.items?.array as? List<Episode>
            items?.lastOrNull()?.iTunes?.setValue(items?.lastOrNull()?.iTunes?.summary?.appending(string) ?: string, forKey = "summary")
        }
        RSSPath.rssChannelItemItunesKeywords -> {
            val items = this.items?.array as? List<Episode>
            items?.lastOrNull()?.iTunes?.setValue(items?.lastOrNull()?.iTunes?.keywords?.appending(string) ?: string, forKey = "keywords")
        }
        RSSPath.rssChannelItemItunesEpisodeType -> {
            val items = this.items?.array as? List<Episode>
            items?.lastOrNull()?.iTunes?.setValue(string, forKey = "episodeType")
        }
        RSSPath.rssChannelItemItunesSeason -> {
            val items = this.items?.array as? List<Episode>
            items?.lastOrNull()?.iTunes?.setValue(string.toLongOrNull(), forKey = "season")
        }
        RSSPath.rssChannelItemItunesEpisode -> {
            val items = this.items?.array as? List<Episode>
            items?.lastOrNull()?.iTunes?.setValue(string.toLongOrNull(), forKey = "episodeNumber")
        }
        else -> {
        }
    }
}

