import UIKit

/// ri-225: a page view controller whose data source steps through three detail screens.
class Ri225PagesController: UIPageViewController, UIPageViewControllerDataSource {
    private lazy var pages: [UIViewController] = [Ri225DetailController(name: "Page 1"), Ri225DetailController(name: "Page 2"), Ri225DetailController(name: "Page 3")]

    override func viewDidLoad() {
        super.viewDidLoad()
        dataSource = self
        setViewControllers([pages[0]], direction: .forward, animated: false)
    }

    func pageViewController(_ pageViewController: UIPageViewController, viewControllerBefore viewController: UIViewController) -> UIViewController? {
        guard let index = pages.firstIndex(of: viewController), index > 0 else { return nil }
        return pages[index - 1]
    }

    func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {
        guard let index = pages.firstIndex(of: viewController), index < pages.count - 1 else { return nil }
        return pages[index + 1]
    }
}
