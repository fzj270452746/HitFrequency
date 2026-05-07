import UIKit

final class VelourCanvasView: UIView {
    private let sheen = CAGradientLayer()
    private let aureole = CALayer()

    override init(frame: CGRect) {
        super.init(frame: frame)
        isUserInteractionEnabled = false
        layer.insertSublayer(sheen, at: 0)
        layer.insertSublayer(aureole, above: sheen)
        sheen.colors = [
            ChromaWardrobe.voidInk.cgColor,
            ChromaWardrobe.dusk.cgColor,
            UIColor(red: 0.16, green: 0.08, blue: 0.24, alpha: 1).cgColor
        ]
        sheen.startPoint = CGPoint(x: 0, y: 0)
        sheen.endPoint = CGPoint(x: 1, y: 1)
        aureole.opacity = 0.55
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        sheen.frame = bounds
        let glint = CAGradientLayer()
        glint.frame = bounds.insetBy(dx: -bounds.width * 0.2, dy: -bounds.height * 0.2)
        glint.colors = [
            ChromaWardrobe.azure.withAlphaComponent(0.33).cgColor,
            UIColor.clear.cgColor,
            ChromaWardrobe.flare.withAlphaComponent(0.28).cgColor
        ]
        glint.locations = [0, 0.55, 1]
        glint.startPoint = CGPoint(x: 0.1, y: 0.1)
        glint.endPoint = CGPoint(x: 0.9, y: 0.9)
        aureole.frame = bounds
        aureole.sublayers?.forEach { $0.removeFromSuperlayer() }
        aureole.addSublayer(glint)
    }
}
