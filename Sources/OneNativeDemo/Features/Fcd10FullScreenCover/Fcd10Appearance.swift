import SwiftUI
import UIKit

/// fcd-10's original app (`NavigationApp.swift` of the Navigation demo) applied this at launch. The function body is
/// copied unchanged; only its container changed, because the Demo app has its own `@main`.
enum Fcd10Appearance {
    /// Applies the warm editorial reskin app-wide via UIKit appearance proxies,
    /// so every screen's navigation bar, tab bar and grouped list picks up the
    /// new palette and serif display type without per-screen boilerplate.
    static func apply() {
        let ink = UIColor(Color.inkPrimary)
        let surface = UIColor(Color.surfaceCard)
        let paper = UIColor(Color.paper)
        let hairline = UIColor(Color.hairline)
        let accent = UIColor(Color.accentColor)

        func serif(_ size: CGFloat, weight: UIFont.Weight) -> UIFont {
            let base = UIFont.systemFont(ofSize: size, weight: weight)
            let descriptor = base.fontDescriptor.withDesign(.serif) ?? base.fontDescriptor
            return UIFont(descriptor: descriptor, size: size)
        }

        let navBar = UINavigationBarAppearance()
        navBar.configureWithOpaqueBackground()
        navBar.backgroundColor = surface
        navBar.shadowColor = hairline
        navBar.titleTextAttributes = [.foregroundColor: ink, .font: serif(17, weight: .semibold)]
        navBar.largeTitleTextAttributes = [.foregroundColor: ink, .font: serif(32, weight: .semibold)]

        UINavigationBar.appearance().standardAppearance = navBar
        UINavigationBar.appearance().scrollEdgeAppearance = navBar
        UINavigationBar.appearance().compactAppearance = navBar
        UINavigationBar.appearance().tintColor = accent

        let tabBar = UITabBarAppearance()
        tabBar.configureWithOpaqueBackground()
        tabBar.backgroundColor = surface
        tabBar.shadowColor = hairline
        UITabBar.appearance().standardAppearance = tabBar
        UITabBar.appearance().scrollEdgeAppearance = tabBar
        UITabBar.appearance().tintColor = accent

        UITableView.appearance().backgroundColor = paper
        UITableView.appearance().separatorColor = hairline
    }
}
