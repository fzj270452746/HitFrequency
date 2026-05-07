import UIKit

class FrostedSlab: UIView {
    private let blur = UIVisualEffectView(effect: UIBlurEffect(style: .systemUltraThinMaterialDark))
    private let rim = CAGradientLayer()

    init(corner: CGFloat = 26) {
        super.init(frame: .zero)
        backgroundColor = ChromaWardrobe.fog
        layer.cornerRadius = corner
        layer.cornerCurve = .continuous
        layer.borderWidth = 1
        layer.borderColor = ChromaWardrobe.haze.cgColor
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.22
        layer.shadowRadius = 22
        layer.shadowOffset = CGSize(width: 0, height: 16)

        blur.isUserInteractionEnabled = false
        blur.layer.cornerRadius = corner
        blur.layer.cornerCurve = .continuous
        blur.clipsToBounds = true
        insertSubview(blur, at: 0)

        rim.colors = [
            ChromaWardrobe.azure.withAlphaComponent(0.5).cgColor,
            ChromaWardrobe.flare.withAlphaComponent(0.2).cgColor,
            ChromaWardrobe.mint.withAlphaComponent(0.4).cgColor
        ]
        rim.startPoint = CGPoint(x: 0, y: 0)
        rim.endPoint = CGPoint(x: 1, y: 1)
        rim.cornerRadius = corner
        rim.opacity = 0.35
        layer.insertSublayer(rim, at: 0)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        blur.frame = bounds
        rim.frame = bounds
    }
}
