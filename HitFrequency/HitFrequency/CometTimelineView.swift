import UIKit

final class CometTimelineView: UIView {
    var spins: [DriftSpin] = [] {
        didSet { setNeedsDisplay() }
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .clear
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func draw(_ rect: CGRect) {
        guard let blade = UIGraphicsGetCurrentContext(), !spins.isEmpty else { return }
        let lineY = rect.midY
        blade.setStrokeColor(ChromaWardrobe.haze.cgColor)
        blade.setLineWidth(2)
        blade.move(to: CGPoint(x: 0, y: lineY))
        blade.addLine(to: CGPoint(x: rect.maxX, y: lineY))
        blade.strokePath()

        let step = max(spins.count / 80, 1)
        let clipped = step == 1 ? spins : Swift.stride(from: 0, to: spins.count, by: step).map { spins[$0] }

        for (idx, spin) in clipped.enumerated() {
            let x = rect.width * CGFloat(idx) / CGFloat(max(clipped.count - 1, 1))
            let radius: CGFloat = spin.qualifies ? 5.5 : 2.5
            let y = spin.qualifies ? lineY - min(CGFloat(spin.win / 6), 28) : lineY + 12
            let color = spin.qualifies ? ChromaWardrobe.mint : ChromaWardrobe.paper.withAlphaComponent(0.25)
            blade.setFillColor(color.cgColor)
            blade.fillEllipse(in: CGRect(x: x - radius, y: y - radius, width: radius * 2, height: radius * 2))
        }
    }
}
