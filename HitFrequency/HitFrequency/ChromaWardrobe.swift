import UIKit

enum ChromaWardrobe {
    static let voidInk = UIColor(red: 0.05, green: 0.05, blue: 0.14, alpha: 1)
    static let dusk = UIColor(red: 0.11, green: 0.13, blue: 0.27, alpha: 1)
    static let flare = UIColor(red: 1.0, green: 0.31, blue: 0.57, alpha: 1)
    static let azure = UIColor(red: 0.21, green: 0.75, blue: 1.0, alpha: 1)
    static let mint = UIColor(red: 0.22, green: 0.92, blue: 0.73, alpha: 1)
    static let amber = UIColor(red: 1.0, green: 0.75, blue: 0.23, alpha: 1)
    static let paper = UIColor(red: 0.93, green: 0.95, blue: 1.0, alpha: 1)
    static let fog = UIColor.white.withAlphaComponent(0.08)
    static let haze = UIColor.white.withAlphaComponent(0.18)
    static let ink = UIColor(red: 0.72, green: 0.78, blue: 0.92, alpha: 1)

    static func prime() {
        let nav = UINavigationBarAppearance()
        nav.configureWithTransparentBackground()
        nav.backgroundColor = .clear
        nav.titleTextAttributes = [
            .foregroundColor: paper,
            .font: UIFont.systemFont(ofSize: 18, weight: .semibold)
        ]
        nav.largeTitleTextAttributes = [
            .foregroundColor: paper,
            .font: UIFont.systemFont(ofSize: 32, weight: .bold)
        ]

        UINavigationBar.appearance().standardAppearance = nav
        UINavigationBar.appearance().scrollEdgeAppearance = nav
        UINavigationBar.appearance().compactAppearance = nav
        UINavigationBar.appearance().tintColor = paper

        UISegmentedControl.appearance().selectedSegmentTintColor = flare
        UISegmentedControl.appearance().setTitleTextAttributes([.foregroundColor: paper], for: .normal)
        UISegmentedControl.appearance().setTitleTextAttributes([.foregroundColor: UIColor.white], for: .selected)
    }
}
