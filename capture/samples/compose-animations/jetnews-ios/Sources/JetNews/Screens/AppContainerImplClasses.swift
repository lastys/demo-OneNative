import Foundation

protocol AppContainer {
    var postsRepository: PostsRepository { get }
    var interestsRepository: InterestsRepository { get }
}

final class AppContainerImpl: Hashable, AppContainer {
    static func == (lhs: AppContainerImpl, rhs: AppContainerImpl) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    var applicationContext: Any?
    lazy var postsRepository: PostsRepository = FakePostsRepository()
    lazy var interestsRepository: InterestsRepository = FakeInterestsRepository()

    init(applicationContext: Any?) {
        self.applicationContext = applicationContext
    }

    init(_ applicationContext: Any?) {
        self.applicationContext = applicationContext
    }
}

