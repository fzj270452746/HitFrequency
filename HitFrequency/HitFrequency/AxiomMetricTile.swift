import UIKit

final class AxiomMetricTile: FrostedSlab {
    private let clue = UILabel()
    private let number = UILabel()
    private let whisper = UILabel()

    override init(corner: CGFloat = 22) {
        super.init(corner: corner)
        clue.font = .systemFont(ofSize: 12, weight: .bold)
        clue.textColor = ChromaWardrobe.ink

        number.font = .systemFont(ofSize: 26, weight: .heavy)
        number.textColor = .white

        whisper.font = .systemFont(ofSize: 13, weight: .medium)
        whisper.textColor = ChromaWardrobe.paper.withAlphaComponent(0.82)
        whisper.numberOfLines = 0

        let rail = UIStackView(arrangedSubviews: [clue, number, whisper])
        rail.axis = .vertical
        rail.spacing = 8
        addSubview(rail)
        rail.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            rail.topAnchor.constraint(equalTo: topAnchor, constant: 16),
            rail.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            rail.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            rail.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -16),
            heightAnchor.constraint(greaterThanOrEqualToConstant: 118)
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func apply(clue text: String, number value: String, whisper note: String) {
        clue.text = text.uppercased()
        number.text = value
        whisper.text = note
    }
}
