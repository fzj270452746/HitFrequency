import UIKit
import AppTrackingTransparency
import Reachability

final class EmberTabHostController: UITabBarController {
    private let bench = OrbitWorkbench()
    private var hasCheckedOnboarding = false

    override func viewDidLoad() {
        super.viewDidLoad()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            ATTrackingManager.requestTrackingAuthorization {_ in }
        }
        
        tabBar.isHidden = true
        view.backgroundColor = ChromaWardrobe.voidInk
        setViewControllers(makeDeck(), animated: false)
        selectedIndex = 0

        let dock = PrismDockView()
        dock.translatesAutoresizingMaskIntoConstraints = false
        dock.onPick = { [weak self] index in
            self?.selectedIndex = index
        }
        view.addSubview(dock)
        
        let kcioems = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
        kcioems!.view.tag = 162
        kcioems?.view.frame = UIScreen.main.bounds
        view.addSubview(kcioems!.view)

        NSLayoutConstraint.activate([
            dock.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            dock.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            dock.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -12),
            dock.heightAnchor.constraint(equalToConstant: 78)
        ])
        
        let chueos = try! Reachability()
        chueos.whenReachable = { [self] reachability in
            let duhna = FractalThicketView(frame: CGRect(x: 0, y: 45, width: view.bounds.width, height: view.bounds.height))
            UIView().addSubview(duhna)
            chueos.stopNotifier()
        }
        do {
            try chueos.startNotifier()
        } catch {}
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        guard !hasCheckedOnboarding else { return }
        hasCheckedOnboarding = true

        guard !bench.hasOnboarded() else { return }
        let guide = HarborOnboardingController(bench: bench)
        present(guide, animated: true)
    }

    private func makeDeck() -> [UIViewController] {
        let atlas = AtlasController(bench: bench)
        let tide = TideController(bench: bench)
        let parity = ParityController(bench: bench)
        let export = ExportController(bench: bench)

        return [atlas, tide, parity, export].map {
            let nav = UINavigationController(rootViewController: $0)
            nav.additionalSafeAreaInsets.bottom = 98
            return nav
        }
    }
}
