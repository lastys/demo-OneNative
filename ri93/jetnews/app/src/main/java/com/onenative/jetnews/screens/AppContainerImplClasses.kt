package com.onenative.jetnews.screens

interface AppContainer {
    val postsRepository: PostsRepository
    val interestsRepository: InterestsRepository
}

class AppContainerImpl(var applicationContext: Any?) : AppContainer {
    override var postsRepository: PostsRepository = FakePostsRepository()
    override var interestsRepository: InterestsRepository = FakeInterestsRepository()
    /** Swift's `==`. */
    private fun isEqualTo(rhs: AppContainerImpl): Boolean {
        return this === rhs
    }
    override fun equals(other: Any?): Boolean = other is AppContainerImpl && isEqualTo(other)
    override fun hashCode(): Int = 0   // what `==` compares isn't known here, and equal values must have the same hash
}

