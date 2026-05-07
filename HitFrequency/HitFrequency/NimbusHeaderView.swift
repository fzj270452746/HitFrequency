import UIKit

final class NimbusHeaderView: UIView {
    let eyebrow = UILabel()
    let title = UILabel()
    let blurb = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)
        eyebrow.font = .systemFont(ofSize: 13, weight: .bold)
        eyebrow.textColor = ChromaWardrobe.mint
        eyebrow.text = "SESSION LAB"

        title.font = .systemFont(ofSize: 30, weight: .heavy)
        title.textColor = .white
        title.numberOfLines = 0

        blurb.font = .systemFont(ofSize: 15, weight: .medium)
        blurb.textColor = ChromaWardrobe.ink
        blurb.numberOfLines = 0

        let rail = UIStackView(arrangedSubviews: [eyebrow, title, blurb])
        rail.axis = .vertical
        rail.spacing = 8
        addSubview(rail)
        rail.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            rail.topAnchor.constraint(equalTo: topAnchor),
            rail.leadingAnchor.constraint(equalTo: leadingAnchor),
            rail.trailingAnchor.constraint(equalTo: trailingAnchor),
            rail.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
