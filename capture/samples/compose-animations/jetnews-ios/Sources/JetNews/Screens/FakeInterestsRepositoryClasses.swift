import Foundation

final class FakeInterestsRepository: Hashable, InterestsRepository {
    static func == (lhs: FakeInterestsRepository, rhs: FakeInterestsRepository) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    let selectedTopics: MutableStateFlow<Set<TopicSelection>> = MutableStateFlow<Set<TopicSelection>>([])
    let selectedPeople: MutableStateFlow<Set<String>> = MutableStateFlow<Set<String>>([])
    let selectedPublications: MutableStateFlow<Set<String>> = MutableStateFlow<Set<String>>([])
    lazy var topics: [InterestSection] = [
            InterestSection(title: "Android", interests: ["Jetpack Compose", "Kotlin", "Jetpack"]),
            InterestSection(title: "Programming", interests: ["Kotlin", "Declarative UIs", "Java", "Unidirectional Data Flow", "C++"]),
            InterestSection(title: "Technology", interests: ["Pixel", "Google"]),
        ]
    lazy var people: [String] = [
            "Kobalt Toral",
            "K'Kola Uvarek",
            "Kris Vriloc",
            "Grala Valdyr",
            "Kruel Valaxar",
            "L'Elij Venonn",
            "Kraag Solazarn",
            "Tava Targesh",
            "Kemarrin Muuda",
        ]
    lazy var publications: [String] = [
            "Kotlin Vibe",
            "Compose Mix",
            "Compose Breakdown",
            "Android Pursue",
            "Kotlin Watchman",
            "Jetpack Ark",
            "Composeshack",
            "Jetpack Point",
            "Compose Tribune",
        ]

    init() {
    }

    // from FakeInterestsRepository.getTopics
    func getTopics() -> Result<[InterestSection], Error> {
        return .success(topics)
    }

    // from FakeInterestsRepository.getPeople
    func getPeople() -> Result<[String], Error> {
        return .success(people)
    }

    // from FakeInterestsRepository.getPublications
    func getPublications() -> Result<[String], Error> {
        return .success(publications)
    }

    // from FakeInterestsRepository.toggleTopicSelection
    func toggleTopicSelection(_ topic: TopicSelection) {
        selectedTopics.update {
                    $0.addOrRemove(topic)
                }
    }

    // from FakeInterestsRepository.togglePersonSelected
    func togglePersonSelected(_ person: String) {
        selectedPeople.update {
                    $0.addOrRemove(person)
                }
    }

    // from FakeInterestsRepository.togglePublicationSelected
    func togglePublicationSelected(_ publication: String) {
        selectedPublications.update {
                    $0.addOrRemove(publication)
                }
    }

    // from FakeInterestsRepository.observeTopicsSelected
    func observeTopicsSelected() -> AsyncStream<Set<TopicSelection>> {
        selectedTopics.stream
    }

    // from FakeInterestsRepository.observePeopleSelected
    func observePeopleSelected() -> AsyncStream<Set<String>> {
        selectedPeople.stream
    }

    // from FakeInterestsRepository.observePublicationSelected
    func observePublicationSelected() -> AsyncStream<Set<String>> {
        selectedPublications.stream
    }
}

