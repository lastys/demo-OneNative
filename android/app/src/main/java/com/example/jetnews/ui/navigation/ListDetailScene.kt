/*
 * Copyright 2026 The Android Open Source Project
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     https://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

package com.example.jetnews.ui.navigation

import androidx.compose.animation.AnimatedContent
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.animation.togetherWith
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Row
import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.compose.ui.Modifier
import androidx.navigation3.runtime.NavEntry
import androidx.navigation3.scene.Scene
import androidx.navigation3.scene.SceneStrategy
import androidx.navigation3.scene.SceneStrategyScope

// OneNative demo (ri-16): ported to Navigation 3 1.0.1 (the offline cache has no 1.1): metadata is a Map<String, Any> with string keys, and the scene keeps
// NavDisplay's default transitions (1.1's ExitTransition.KeepUntilTransitionsFinished is internal in 1.0.1). The layout is JetNews's.
class ListDetailScene<T : Any>(
    override val key: Any,
    val listEntry: NavEntry<T>,
    val detailEntry: NavEntry<T>?,
    override val previousEntries: List<NavEntry<T>>,
) : Scene<T> {

    override val entries: List<NavEntry<T>> = listOfNotNull(listEntry, detailEntry)
    override val content: @Composable (() -> Unit) = {
        val listConfiguration = listEntry.metadata[ListMetadataKey] as? ListConfiguration ?: ListConfiguration()

        Row {
            Box(modifier = listConfiguration.modifier) {
                listEntry.Content()
            }
            Box(
                modifier = (detailEntry?.metadata?.get(DetailMetadataKey) as? DetailConfiguration)?.modifier ?: Modifier,
            ) {
                AnimatedContent(
                    targetState = detailEntry,
                    contentKey = { entry -> entry?.contentKey ?: "detailPlaceholder" },
                    transitionSpec = {
                        fadeIn() togetherWith fadeOut()
                    },
                ) { entry ->
                    if (entry == null) {
                        listConfiguration.detailPlaceholder()
                    } else {
                        entry.Content()
                    }
                }
            }
        }
    }

    sealed interface PaneConfiguration {
        val modifier: Modifier
    }

    data class ListConfiguration(override val modifier: Modifier = Modifier, val detailPlaceholder: @Composable () -> Unit = {}) :
        PaneConfiguration

    data class DetailConfiguration(override val modifier: Modifier = Modifier) : PaneConfiguration

    companion object {
        const val ListMetadataKey = "ListDetailScene.list"
        const val DetailMetadataKey = "ListDetailScene.detail"

        fun list(listConfiguration: ListConfiguration = ListConfiguration()): Map<String, Any> = mapOf(ListMetadataKey to listConfiguration)

        fun detail(detailConfiguration: DetailConfiguration = DetailConfiguration()): Map<String, Any> = mapOf(DetailMetadataKey to detailConfiguration)
    }
}

@Composable
fun <T : Any> rememberListDetailSceneStrategy(isExpandedScreen: Boolean) = remember(isExpandedScreen) {
    ListDetailSceneStrategy<T>(isExpandedScreen)
}

class ListDetailSceneStrategy<T : Any>(val isExpandedScreen: Boolean) : SceneStrategy<T> {
    override fun SceneStrategyScope<T>.calculateScene(entries: List<NavEntry<T>>): Scene<T>? {
        if (!isExpandedScreen) return null

        val lastEntry = entries.lastOrNull() ?: return null
        if (ListDetailScene.ListMetadataKey !in lastEntry.metadata &&
            ListDetailScene.DetailMetadataKey !in lastEntry.metadata
        ) {
            return null
        }

        val listEntryIndex = entries.indexOfLast { ListDetailScene.ListMetadataKey in it.metadata }
        if (listEntryIndex == -1) return null

        val listEntry = entries[listEntryIndex]
        val detailEntry = entries.getOrNull(listEntryIndex + 1)
            ?.takeIf { ListDetailScene.DetailMetadataKey in it.metadata }

        return ListDetailScene(
            key = listEntry.contentKey,
            listEntry = listEntry,
            detailEntry = detailEntry,
            previousEntries = entries.take(listEntryIndex),
        )
    }
}
