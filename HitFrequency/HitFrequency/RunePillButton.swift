import UIKit

final class RunePillButton: UIButton {
    private let glaze = CAGradientLayer()
    private let glyphLabel = UILabel()
    private let wordLabel = UILabel()

    init(glyph: String, words: String) {
        super.init(frame: .zero)
        layer.cornerRadius = 18
        layer.cornerCurve = .continuous
        layer.masksToBounds = false
        glaze.colors = [ChromaWardrobe.flare.cgColor, ChromaWardrobe.azure.cgColor]
        glaze.startPoint = CGPoint(x: 0, y: 0.5)
        glaze.endPoint = CGPoint(x: 1, y: 0.5)
        layer.insertSublayer(glaze, at: 0)
        layer.shadowColor = ChromaWardrobe.azure.cgColor
        layer.shadowOpacity = 0.3
        layer.shadowRadius = 18
        layer.shadowOffset = CGSize(width: 0, height: 12)

        glyphLabel.text = glyph
        glyphLabel.font = .systemFont(ofSize: 19, weight: .bold)
        glyphLabel.textColor = .white

        wordLabel.text = words
        wordLabel.font = .systemFont(ofSize: 15, weight: .semibold)
        wordLabel.textColor = .white

        let rail = UIStackView(arrangedSubviews: [glyphLabel, wordLabel])
        rail.axis = .horizontal
        rail.spacing = 8
        rail.alignment = .center
        rail.isUserInteractionEnabled = false
        addSubview(rail)
        rail.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            rail.centerXAnchor.constraint(equalTo: centerXAnchor),
            rail.centerYAnchor.constraint(equalTo: centerYAnchor),
            rail.leadingAnchor.constraint(greaterThanOrEqualTo: leadingAnchor, constant: 14),
            rail.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor, constant: -14),
            heightAnchor.constraint(equalToConstant: 56)
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override var isHighlighted: Bool {
        didSet {
            let scale: CGFloat = isHighlighted ? 0.96 : 1
            UIView.animate(withDuration: 0.16) {
                self.transform = CGAffineTransform(scaleX: scale, y: scale)
                self.alpha = self.isHighlighted ? 0.9 : 1
            }
        }
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        glaze.frame = bounds
    }
}
