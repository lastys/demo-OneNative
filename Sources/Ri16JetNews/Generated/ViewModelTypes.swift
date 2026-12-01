import Foundation

struct ErrorMessage: Hashable {
    var id: Int64
    var messageId: String
}

struct HomeViewModelState: Hashable {
    var postsFeed: PostsFeed? = nil
    var favorites: Set<String> = []
    var isLoading: Bool = false
    var errorMessages: [ErrorMessage] = []
    var searchInput: String = ""

    // from HomeViewModelState.toUiState
    func toUiState() -> HomeUiState {
        postsFeed == nil ? HomeUiState.NoPosts(
                    isLoading: isLoading,
                    errorMessages: errorMessages,
                    searchInput: searchInput,
                ) : HomeUiState.HasPosts(
                    postsFeed: postsFeed!,
                    favorites: favorites,
                    isLoading: isLoading,
                    errorMessages: errorMessages,
                    searchInput: searchInput,
                )
    }
}

struct InterestSection: Hashable {
    var title: String
    var interests: [String]
}

protocol InterestsRepository {
    func getTopics() async throws -> Result<[InterestSection], Error>
    func getPeople() async throws -> Result<[String], Error>
    func getPublications() async throws -> Result<[String], Error>
    func toggleTopicSelection(_ topic: TopicSelection) async throws
    func togglePersonSelected(_ person: String) async throws
    func togglePublicationSelected(_ publication: String) async throws
    func observeTopicsSelected() -> AsyncStream<Set<TopicSelection>>
    func observePeopleSelected() -> AsyncStream<Set<String>>
    func observePublicationSelected() -> AsyncStream<Set<String>>
}

struct InterestsUiState: Hashable {
    var topics: [InterestSection] = []
    var people: [String] = []
    var publications: [String] = []
    var loading: Bool = false
}

struct Markup: Hashable {
    var type: MarkupType
    var start: Int
    var end: Int
    var href: String? = nil
}

enum MarkupType: Hashable, CaseIterable {
    case link
    case code
    case italic
    case bold
}

struct Metadata: Hashable {
    var author: PostAuthor
    var date: String
    var readTimeMinutes: Int
}

struct Paragraph: Hashable {
    var type: ParagraphType
    var text: String
    var markups: [Markup] = []
}

enum ParagraphType: Hashable, CaseIterable {
    case title
    case caption
    case header
    case subhead
    case text
    case codeBlock
    case quote
    case bullet
}

struct Post: Hashable {
    var id: String
    var title: String
    var subtitle: String? = nil
    var url: String
    var publication: Publication? = nil
    var metadata: Metadata
    var paragraphs: [Paragraph] = []
    var imageId: String
    var imageThumbId: String
}

struct PostAuthor: Hashable {
    var name: String
    var url: String? = nil
}

struct PostUiState: Hashable {
    var post: Post? = nil
    var initialFirstVisibleItemIndex: Int = 0
    var initialFirstVisibleItemScrollOffset: Int = 0
    var isFavorite: Bool = false
    var loading: Bool = false
}

struct PostsFeed: Hashable {
    var highlightedPost: Post
    var recommendedPosts: [Post]
    var popularPosts: [Post]
    var recentPosts: [Post]

    // from PostsFeed.allPosts
    var allPosts: [Post] {
        [highlightedPost] + recommendedPosts + popularPosts + recentPosts
    }
}

protocol PostsRepository {
    func getPost(_ postId: String?) async throws -> Result<Post, Error>
    func getPostsFeed() async throws -> Result<PostsFeed, Error>
    func observeFavorites() -> AsyncStream<Set<String>>
    func observePostsFeed() -> AsyncStream<PostsFeed?>
    func toggleFavorite(_ postId: String) async throws
}

struct Publication: Hashable {
    var name: String
    var logoUrl: String
}

struct TopicSelection: Hashable {
    var section: String
    var topic: String
}

