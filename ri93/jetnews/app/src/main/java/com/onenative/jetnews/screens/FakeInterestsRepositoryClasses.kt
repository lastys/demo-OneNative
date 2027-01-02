package com.onenative.jetnews.screens

import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.update

class FakeInterestsRepository : InterestsRepository {
    val selectedTopics: MutableStateFlow<Set<TopicSelection>> = MutableStateFlow<Set<TopicSelection>>(emptySet())
    val selectedPeople: MutableStateFlow<Set<String>> = MutableStateFlow<Set<String>>(emptySet())
    val selectedPublications: MutableStateFlow<Set<String>> = MutableStateFlow<Set<String>>(emptySet())
    var topics: List<InterestSection> = listOf(InterestSection(title = "Android", interests = listOf("Jetpack Compose", "Kotlin", "Jetpack")), InterestSection(title = "Programming", interests = listOf("Kotlin", "Declarative UIs", "Java", "Unidirectional Data Flow", "C++")), InterestSection(title = "Technology", interests = listOf("Pixel", "Google")))
    var people: List<String> = listOf("Kobalt Toral", "K'Kola Uvarek", "Kris Vriloc", "Grala Valdyr", "Kruel Valaxar", "L'Elij Venonn", "Kraag Solazarn", "Tava Targesh", "Kemarrin Muuda")
    var publications: List<String> = listOf("Kotlin Vibe", "Compose Mix", "Compose Breakdown", "Android Pursue", "Kotlin Watchman", "Jetpack Ark", "Composeshack", "Jetpack Point", "Compose Tribune")
    override suspend fun getTopics(): Result<List<InterestSection>> {
        return Result.success(topics)
    }
    override suspend fun getPeople(): Result<List<String>> {
        return Result.success(people)
    }
    override suspend fun getPublications(): Result<List<String>> {
        return Result.success(publications)
    }
    override suspend fun toggleTopicSelection(topic: TopicSelection) {
        selectedTopics.update {
            it.addOrRemove(topic)
        }
    }
    override suspend fun togglePersonSelected(person: String) {
        selectedPeople.update {
            it.addOrRemove(person)
        }
    }
    override suspend fun togglePublicationSelected(publication: String) {
        selectedPublications.update {
            it.addOrRemove(publication)
        }
    }
    override fun observeTopicsSelected(): kotlinx.coroutines.flow.Flow<Set<TopicSelection>> {
        return selectedTopics.stream
    }
    override fun observePeopleSelected(): kotlinx.coroutines.flow.Flow<Set<String>> {
        return selectedPeople.stream
    }
    override fun observePublicationSelected(): kotlinx.coroutines.flow.Flow<Set<String>> {
        return selectedPublications.stream
    }
}

