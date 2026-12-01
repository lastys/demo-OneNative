import Foundation
import Combine

/// Translated by OneNative from the Kotlin ViewModel `InterestsViewModel` (app\src\main\java\com\example\jetnews\ui\interests\InterestsViewModel.kt).
final class InterestsViewModel: ObservableObject {
    private let viewModelScope = ViewModelScope()
    private let interestsRepository: any InterestsRepository
    @Published private(set) var uiState: InterestsUiState = InterestsUiState(loading: true)
    @Published private(set) var selectedTopics: Set<TopicSelection> = []
    @Published private(set) var selectedPeople: Set<String> = []
    @Published private(set) var selectedPublications: Set<String> = []

    init(interestsRepository: any InterestsRepository) {
        self.interestsRepository = interestsRepository
        viewModelScope.launch { [weak self] in
            guard let stream = self?.interestsRepository.observeTopicsSelected() else { return }
            for await value in stream {
                guard let self else { return }
                self.selectedTopics = value
            }
        }
        viewModelScope.launch { [weak self] in
            guard let stream = self?.interestsRepository.observePeopleSelected() else { return }
            for await value in stream {
                guard let self else { return }
                self.selectedPeople = value
            }
        }
        viewModelScope.launch { [weak self] in
            guard let stream = self?.interestsRepository.observePublicationSelected() else { return }
            for await value in stream {
                guard let self else { return }
                self.selectedPublications = value
            }
        }
        refreshAll()
    }

    func toggleTopicSelection(_ topic: TopicSelection) {
        viewModelScope.launch { [weak self] in
            guard let self else { return }
            try await interestsRepository.toggleTopicSelection(topic)
        }
    }

    func togglePersonSelected(_ person: String) {
        viewModelScope.launch { [weak self] in
            guard let self else { return }
            try await interestsRepository.togglePersonSelected(person)
        }
    }

    func togglePublicationSelected(_ publication: String) {
        viewModelScope.launch { [weak self] in
            guard let self else { return }
            try await interestsRepository.togglePublicationSelected(publication)
        }
    }

    private func refreshAll() {
        uiState = { var copy = $0; copy.loading = true; return copy }(uiState)
        viewModelScope.launch { [weak self] in
            guard let self else { return }
            async let topicsDeferred = interestsRepository.getTopics()
            async let peopleDeferred = interestsRepository.getPeople()
            async let publicationsDeferred = interestsRepository.getPublications()
            let topics = ((try? await topicsDeferred.get()) ?? [])
            let people = ((try? await peopleDeferred.get()) ?? [])
            let publications = ((try? await publicationsDeferred.get()) ?? [])
            uiState = { var copy = $0; copy.loading = false; copy.topics = $1; copy.people = $2; copy.publications = $3; return copy }(uiState, topics, people, publications)
        }
    }

    // TODO(OneNative): `provideFactory()` was not translated — a companion object function: the type `InterestsRepository` isn't a primitive, collection or type declared in the project
}

extension InterestsViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make() -> InterestsViewModel {
        InterestsViewModel(interestsRepository: AppDependencies.interestsRepository)
    }
}
