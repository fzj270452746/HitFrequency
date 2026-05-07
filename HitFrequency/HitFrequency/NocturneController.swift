import UIKit

class NocturneController: UIViewController {
    let canvas = VelourCanvasView()
    let scroller = UIScrollView()
    let rail = UIStackView()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = ChromaWardrobe.voidInk
        buildScaffold()
    }

    private func buildScaffold() {
        canvas.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(canvas)

        scroller.showsVerticalScrollIndicator = false
        scroller.alwaysBounceVertical = true
        scroller.contentInsetAdjustmentBehavior = .always
        scroller.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scroller)

        rail.axis = .vertical
        rail.spacing = 18
        rail.translatesAutoresizingMaskIntoConstraints = false
        scroller.addSubview(rail)

        NSLayoutConstraint.activate([
            canvas.topAnchor.constraint(equalTo: view.topAnchor),
            canvas.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            canvas.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            canvas.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            scroller.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scroller.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scroller.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scroller.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            rail.topAnchor.constraint(equalTo: scroller.contentLayoutGuide.topAnchor, constant: 16),
            rail.leadingAnchor.constraint(equalTo: scroller.frameLayoutGuide.leadingAnchor, constant: 20),
            rail.trailingAnchor.constraint(equalTo: scroller.frameLayoutGuide.trailingAnchor, constant: -20),
            rail.bottomAnchor.constraint(equalTo: scroller.contentLayoutGuide.bottomAnchor, constant: -32)
        ])
    }

    func wrap(_ view: UIView, insets: UIEdgeInsets = .zero) -> UIView {
        let box = UIView()
        box.addSubview(view)
        view.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            view.topAnchor.constraint(equalTo: box.topAnchor, constant: insets.top),
            view.leadingAnchor.constraint(equalTo: box.leadingAnchor, constant: insets.left),
            view.trailingAnchor.constraint(equalTo: box.trailingAnchor, constant: -insets.right),
            view.bottomAnchor.constraint(equalTo: box.bottomAnchor, constant: -insets.bottom)
        ])
        return box
    }
}
