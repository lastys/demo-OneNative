package com.onenative.jetnews.screens

enum class AppDependencies {
    ;

    companion object {
        val container = AppContainerImpl(applicationContext = null)
        val interestsRepository: InterestsRepository
            get() = container.interestsRepository
        val postsRepository: PostsRepository
            get() = container.postsRepository
    }
}

