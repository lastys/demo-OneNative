package com.onenative.jetnews.screens

interface AppContainer {
    val postsRepository: PostsRepository
    val interestsRepository: InterestsRepository
}

class AppContainerImpl(var applicationContext: Any?) : AppContainer {
    override var postsRepository: PostsRepository = FakePostsRepository()
    override var interestsRepository: InterestsRepository = FakeInterestsRepository()
}

