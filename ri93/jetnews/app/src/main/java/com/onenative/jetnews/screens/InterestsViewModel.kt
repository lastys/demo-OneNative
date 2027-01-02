package com.onenative.jetnews.screens

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.launch

class InterestsViewModel : ViewModel() {
    private val _uiState = MutableStateFlow<InterestsUiState>(InterestsUiState(loading = true))
    val uiState: StateFlow<InterestsUiState> = _uiState.asStateFlow()
    private val _selectedTopics = MutableStateFlow<Set<TopicSelection>>(emptySet())
    val selectedTopics: StateFlow<Set<TopicSelection>> = _selectedTopics.asStateFlow()
    private val _selectedPeople = MutableStateFlow<Set<String>>(emptySet())
    val selectedPeople: StateFlow<Set<String>> = _selectedPeople.asStateFlow()
    private val _selectedPublications = MutableStateFlow<Set<String>>(emptySet())
    val selectedPublications: StateFlow<Set<String>> = _selectedPublications.asStateFlow()
    fun setUiState(value: InterestsUiState) { _uiState.value = value }
    fun setSelectedTopics(value: Set<TopicSelection>) { _selectedTopics.value = value }
    fun setSelectedPeople(value: Set<String>) { _selectedPeople.value = value }
    fun setSelectedPublications(value: Set<String>) { _selectedPublications.value = value }
    val viewModelScope: ViewModelScope = ViewModelScope()
    var interestsRepository: Any? = null // Swift: val interestsRepository: any InterestsRepository
    fun toggleTopicSelection(topic: TopicSelection) {
        TODO("port from Swift")
        // Swift:
        // viewModelScope.launch { [weak self] in
        // guard let self else { return }
        // try await interestsRepository.toggleTopicSelection(topic)
        // }
    }
    fun togglePersonSelected(person: String) {
        TODO("port from Swift")
        // Swift:
        // viewModelScope.launch { [weak self] in
        // guard let self else { return }
        // try await interestsRepository.togglePersonSelected(person)
        // }
    }
    fun togglePublicationSelected(publication: String) {
        TODO("port from Swift")
        // Swift:
        // viewModelScope.launch { [weak self] in
        // guard let self else { return }
        // try await interestsRepository.togglePublicationSelected(publication)
        // }
    }
    fun refreshAll() {
        TODO("port from Swift")
        // Swift:
        // uiState = { var copy = $0
        // copy.loading = true; return copy }(uiState)
        // viewModelScope.launch { [weak self] in
        // guard let self else { return }
        // async let topicsDeferred = interestsRepository.getTopics()
        // async let peopleDeferred = interestsRepository.getPeople()
        // async let publicationsDeferred = interestsRepository.getPublications()
        // let topics = ((try? await topicsDeferred.get()) ?? [])
        // let people = ((try? await peopleDeferred.get()) ?? [])
        // let publications = ((try? await publicationsDeferred.get()) ?? [])
        // uiState = { var copy = $0
        // copy.loading = false; copy.topics = $1; copy.people = $2; copy.publications = $3; return copy }(uiState, topics, people, publications)
        // }
    }
}
