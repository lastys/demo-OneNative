package com.onenative.jetnews.screens

import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.update

class FakeInterestsRepository : InterestsRepository {
    val selectedTopics: MutableStateFlow<Set<TopicSelection>> = MutableStateFlow<Set<TopicSelection>>(emptyList())
    val selectedPeople: MutableStateFlow<Set<String>> = MutableStateFlow<Set<String>>(emptyList())
    val selectedPublications: MutableStateFlow<Set<String>> = MutableStateFlow<Set<String>>(emptyList())
    var topics: List<InterestSection> = listOf(InterestSection(title = "Android", interests = listOf("Jetpack Compose", "Kotlin", "Jetpack")), InterestSection(title = "Programming", interests = listOf("Kotlin", "Declarative UIs", "Java", "Unidirectional Data Flow", "C++")), InterestSection(title = "Technology", interests = listOf("Pixel", "Google")))
    var people: List<String> = listOf("Kobalt Toral", "K'Kola Uvarek", "Kris Vriloc", "Grala Valdyr", "Kruel Valaxar", "L'Elij Venonn", "Kraag Solazarn", "Tava Targesh", "Kemarrin Muuda")
    var publications: List<String> = listOf("Kotlin Vibe", "Compose Mix", "Compose Breakdown", "Android Pursue", "Kotlin Watchman", "Jetpack Ark", "Composeshack", "Jetpack Point", "Compose Tribune")
    // ONENATIVE-REVIEW (confidence: low): not translated — part of the body needs Swift type context (`.member`, argument labels, `#selector`, a capture list or a conditional binding). Original Swift:
    // func getTopics() -> Result<[InterestSection], Error> {
    //     return .success(topics)
    // }
    override fun getTopics(): Result<List<InterestSection>> {
        TODO("Port from Swift: getTopics")
    }
    // ONENATIVE-REVIEW (confidence: low): not translated — part of the body needs Swift type context (`.member`, argument labels, `#selector`, a capture list or a conditional binding). Original Swift:
    // func getPeople() -> Result<[String], Error> {
    //     return .success(people)
    // }
    override fun getPeople(): Result<List<String>> {
        TODO("Port from Swift: getPeople")
    }
    // ONENATIVE-REVIEW (confidence: low): not translated — part of the body needs Swift type context (`.member`, argument labels, `#selector`, a capture list or a conditional binding). Original Swift:
    // func getPublications() -> Result<[String], Error> {
    //     return .success(publications)
    // }
    override fun getPublications(): Result<List<String>> {
        TODO("Port from Swift: getPublications")
    }
    override fun toggleTopicSelection(topic: TopicSelection) {
        selectedTopics.update {
            it.addOrRemove(topic)
        }
    }
    override fun togglePersonSelected(person: String) {
        selectedPeople.update {
            it.addOrRemove(person)
        }
    }
    override fun togglePublicationSelected(publication: String) {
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
    /** Swift's `==`. */
    private fun isEqualTo(rhs: FakeInterestsRepository): Boolean {
        return this === rhs
    }
    override fun equals(other: Any?): Boolean = other is FakeInterestsRepository && isEqualTo(other)
    override fun hashCode(): Int = 0   // what `==` compares isn't known here, and equal values must have the same hash
}

