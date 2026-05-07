import UIKit

final class BespokeAlertController: UIViewController {
    private let headline: String
    private let messageText: String
    private let actionText: String
    private let actionBlock: (() -> Void)?

    init(headline: String, messageText: String, actionText: String = "Close", actionBlock: (() -> Void)? = nil) {
        self.headline = headline
        self.messageText = messageText
        self.actionText = actionText
        self.actionBlock = actionBlock
        super.init(nibName: nil, bundle: nil)
        modalPresentationStyle = .overFullScreen
        modalTransitionStyle = .crossDissolve
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.black.withAlphaComponent(0.45)

        let slab = FrostedSlab(corner: 28)
        view.addSubview(slab)
        slab.translatesAutoresizingMaskIntoConstraints = false

        let titleLabel = UILabel()
        titleLabel.font = .systemFont(ofSize: 24, weight: .heavy)
        titleLabel.textColor = .white
        titleLabel.text = headline
        titleLabel.numberOfLines = 0

        let messageLabel = UILabel()
        messageLabel.font = .systemFont(ofSize: 15, weight: .medium)
        messageLabel.textColor = ChromaWardrobe.ink
        messageLabel.text = messageText
        messageLabel.numberOfLines = 0

        let close = RunePillButton(glyph: "✦", words: actionText)
        close.addTarget(self, action: #selector(tapClose), for: .touchUpInside)

        let rail = UIStackView(arrangedSubviews: [titleLabel, messageLabel, close])
        rail.axis = .vertical
        rail.spacing = 18
        slab.addSubview(rail)
        rail.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            slab.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            slab.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 28),
            slab.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -28),

            rail.topAnchor.constraint(equalTo: slab.topAnchor, constant: 22),
            rail.leadingAnchor.constraint(equalTo: slab.leadingAnchor, constant: 20),
            rail.trailingAnchor.constraint(equalTo: slab.trailingAnchor, constant: -20),
            rail.bottomAnchor.constraint(equalTo: slab.bottomAnchor, constant: -20)
        ])
    }

    @objc private func tapClose() {
        dismiss(animated: true) { [actionBlock] in
            actionBlock?()
        }
    }
}
