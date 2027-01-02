package com.onenative.jetnews.screens

data class ErrorMessage(val id: Long, val messageId: String)

data class HomeViewModelState(val postsFeed: PostsFeed? = null, val favorites: Set<String> = emptySet(), val isLoading: Boolean = false, val errorMessages: List<ErrorMessage> = emptyList(), val searchInput: String = "") {
    fun toUiState(): HomeUiState {
        return if (postsFeed == null) HomeUiState.NoPosts(
            isLoading = isLoading,
            errorMessages = errorMessages,
            searchInput = searchInput
        ) else HomeUiState.HasPosts(
            postsFeed = postsFeed!!,
            favorites = favorites,
            isLoading = isLoading,
            errorMessages = errorMessages,
            searchInput = searchInput
        )
    }
}

data class InterestSection(val title: String, val interests: List<String>)

interface InterestsRepository {
    suspend fun getTopics(): Result<List<InterestSection>>
    suspend fun getPeople(): Result<List<String>>
    suspend fun getPublications(): Result<List<String>>
    suspend fun toggleTopicSelection(topic: TopicSelection)
    suspend fun togglePersonSelected(person: String)
    suspend fun togglePublicationSelected(publication: String)
    fun observeTopicsSelected(): kotlinx.coroutines.flow.Flow<Set<TopicSelection>>
    fun observePeopleSelected(): kotlinx.coroutines.flow.Flow<Set<String>>
    fun observePublicationSelected(): kotlinx.coroutines.flow.Flow<Set<String>>
}

data class InterestsUiState(val topics: List<InterestSection> = emptyList(), val people: List<String> = emptyList(), val publications: List<String> = emptyList(), val loading: Boolean = false)

data class Markup(val type: MarkupType, val start: Int, val end: Int, val href: String? = null)

enum class MarkupType {
    link,
    code,
    italic,
    bold;

    companion object {
        val allCases: List<MarkupType> get() = entries.toList()
    }
}

data class Metadata(val author: PostAuthor, val date: String, val readTimeMinutes: Int)

data class Paragraph(val type: ParagraphType, val text: String, val markups: List<Markup> = emptyList())

enum class ParagraphType {
    title,
    caption,
    header,
    subhead,
    text,
    codeBlock,
    quote,
    bullet;

    companion object {
        val allCases: List<ParagraphType> get() = entries.toList()
    }
}

data class Post(val id: String, val title: String, val subtitle: String? = null, val url: String, val publication: Publication? = null, val metadata: Metadata, val paragraphs: List<Paragraph> = emptyList(), val imageId: String, val imageThumbId: String)

data class PostAuthor(val name: String, val url: String? = null)

data class PostUiState(val post: Post? = null, val initialFirstVisibleItemIndex: Int = 0, val initialFirstVisibleItemScrollOffset: Int = 0, val isFavorite: Boolean = false, val loading: Boolean = false)

data class PostsFeed(val highlightedPost: Post, val recommendedPosts: List<Post>, val popularPosts: List<Post>, val recentPosts: List<Post>) {
    val allPosts: List<Post>
        get() = listOf(highlightedPost) + recommendedPosts + popularPosts + recentPosts
}

interface PostsRepository {
    suspend fun getPost(postId: String?): Result<Post>
    suspend fun getPostsFeed(): Result<PostsFeed>
    fun observeFavorites(): kotlinx.coroutines.flow.Flow<Set<String>>
    fun observePostsFeed(): kotlinx.coroutines.flow.Flow<PostsFeed?>
    suspend fun toggleFavorite(postId: String)
}

data class Publication(val name: String, val logoUrl: String)

data class TopicSelection(val section: String, val topic: String)

