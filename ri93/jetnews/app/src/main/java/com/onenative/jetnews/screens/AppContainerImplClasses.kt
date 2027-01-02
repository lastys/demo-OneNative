package com.onenative.jetnews.screens

interface AppContainer {
    val postsRepository: PostsRepository
    val interestsRepository: InterestsRepository
}

class AppContainerImpl : AppContainer {
    var applicationContext: Any? = null
    override var postsRepository: PostsRepository = FakePostsRepository()
    override var interestsRepository: InterestsRepository = FakeInterestsRepository()
    // ONENATIVE-REVIEW (confidence: low): not translated — it does more than assign values to properties. Original Swift:
    // init(applicationContext: Any?) {
    //     self.applicationContext = applicationContext
    // }
    // ONENATIVE-REVIEW (confidence: low): not translated — it does more than assign values to properties. Original Swift:
    // init(_ applicationContext: Any?) {
    //     self.applicationContext = applicationContext
    // }
    /** Swift's `==`. */
    private fun isEqualTo(rhs: AppContainerImpl): Boolean {
        return this === rhs
    }
    override fun equals(other: Any?): Boolean = other is AppContainerImpl && isEqualTo(other)
    override fun hashCode(): Int = 0   // what `==` compares isn't known here, and equal values must have the same hash
}

