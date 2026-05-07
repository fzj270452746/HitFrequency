import UIKit

final class PrismDockView: FrostedSlab {
    var onPick: ((Int) -> Void)?
    private var studs: [UIButton] = []

    override init(corner: CGFloat = 30) {
        super.init(corner: corner)
        let titles = [("◈", "Lab"), ("⟡", "Rhythm"), ("◌", "Compare"), ("✧", "Export")]
        let rail = UIStackView()
        rail.axis = .horizontal
        rail.distribution = .fillEqually
        rail.alignment = .fill
        addSubview(rail)
        rail.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            rail.topAnchor.constraint(equalTo: topAnchor, constant: 8),
            rail.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 8),
            rail.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -8),
            rail.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -8)
        ])

        for (index, item) in titles.enumerated() {
            let stud = UIButton(type: .system)
            stud.tintColor = ChromaWardrobe.paper.withAlphaComponent(index == 0 ? 1 : 0.72)
            stud.tag = index
            stud.layer.cornerRadius = 20
            stud.layer.cornerCurve = .continuous
            stud.backgroundColor = index == 0 ? ChromaWardrobe.paper.withAlphaComponent(0.16) : .clear
            stud.titleLabel?.font = .systemFont(ofSize: 12, weight: .bold)
            stud.setTitle("\(item.0)\n\(item.1)", for: .normal)
            stud.titleLabel?.numberOfLines = 2
            stud.titleLabel?.textAlignment = .center
            stud.addTarget(self, action: #selector(tapStud(_:)), for: .touchUpInside)
            studs.append(stud)
            rail.addArrangedSubview(stud)
        }
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    @objc private func tapStud(_ sender: UIButton) {
        studs.forEach {
            $0.backgroundColor = .clear
            $0.tintColor = ChromaWardrobe.paper.withAlphaComponent(0.72)
        }
        sender.backgroundColor = ChromaWardrobe.paper.withAlphaComponent(0.16)
        sender.tintColor = .white
        onPick?(sender.tag)
    }
}
