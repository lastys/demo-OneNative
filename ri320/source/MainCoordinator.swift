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
        home.title = "Home"
        home.onBuy = { [weak self] count in
            self?.showDetail(count: count)
        }
        home.onHelp = { [weak self] in self?.showHelp() }
        home.onFixed = { [weak self] in self?.showFixed() }
        navigationController.pushViewController(home, animated: false)
    }

    func showDetail(count: Int) {
        let detail = DetailViewController.instantiate()
        detail.count = count
        detail.onDone = { [weak self] in
            self?.navigationController.popViewController(animated: true)
        }
        navigationController.pushViewController(detail, animated: true)
    }

    func showFixed() {
        let fixed = FixedViewController.instantiate()
        fixed.onBack = { [weak self] in
            self?.navigationController.popViewController(animated: true)
        }
        navigationController.pushViewController(fixed, animated: true)
    }

    func showHelp() {
        let help = HelpViewController.instantiate()
        help.onClose = { [weak self] in self?.navigationController.dismiss(animated: true) }
        navigationController.present(help, animated: true)
    }
}
