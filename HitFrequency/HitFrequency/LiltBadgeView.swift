import UIKit

final class LiltBadgeView: FrostedSlab {
    private let chip = UIView()
    private let label = UILabel()
    private let value = UILabel()

    override init(corner: CGFloat = 18) {
        super.init(corner: corner)
        chip.layer.cornerRadius = 7

        label.font = .systemFont(ofSize: 13, weight: .semibold)
        label.textColor = ChromaWardrobe.ink

        value.font = .systemFont(ofSize: 16, weight: .bold)
        value.textColor = .white

        let row = UIStackView(arrangedSubviews: [chip, label, UIView(), value])
        row.axis = .horizontal
        row.alignment = .center
        row.spacing = 10
        addSubview(row)
        row.translatesAutoresizingMaskIntoConstraints = false
        chip.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            chip.widthAnchor.constraint(equalToConstant: 14),
            chip.heightAnchor.constraint(equalToConstant: 14),
            row.topAnchor.constraint(equalTo: topAnchor, constant: 12),
            row.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 14),
            row.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -14),
            row.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -12)
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func apply(label title: String, value text: String, tint: UIColor) {
        chip.backgroundColor = tint
        label.text = title
        value.text = text
    }
}
