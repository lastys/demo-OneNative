import UIKit

protocol Coordinator: AnyObject {
    var childCoordinators: [Coordinator] { get set }
    var navigationController: UINavigationController { get }
    func start()
}

class MainCoordinator: Coordinator {
    var childCoordinators = [Coordinator]()
    let navigationController: UINavigationController

    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }

    func start() {
        let home = HomeViewController.instantiate()
        home.title = "Enter"
        home.onGo = { [weak self] in self?.showDetail() }
        navigationController.pushViewController(home, animated: false)
    }

    func showDetail() {
        let detail = DetailViewController.instantiate()
        navigationController.pushViewController(detail, animated: true)
    }
}
