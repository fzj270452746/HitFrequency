import UIKit

final class GlyphHistogramView: UIView {
    var points: [CGFloat] = [] {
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
        guard let blade = UIGraphicsGetCurrentContext(), !points.isEmpty else { return }
        let inset = rect.insetBy(dx: 6, dy: 8)
        let top = points.max() ?? 1
        let width = max(inset.width / CGFloat(points.count), 8)

        for (index, value) in points.enumerated() {
            let ratio = top == 0 ? 0 : value / top
            let height = inset.height * ratio
            let x = inset.minX + CGFloat(index) * width
            let bar = UIBezierPath(
                roundedRect: CGRect(x: x + 3, y: inset.maxY - height, width: width - 6, height: height),
                cornerRadius: 8
            )
            blade.saveGState()
            blade.addPath(bar.cgPath)
            blade.clip()
            let shade = CGGradient(
                colorsSpace: CGColorSpaceCreateDeviceRGB(),
                colors: [ChromaWardrobe.azure.cgColor, ChromaWardrobe.flare.cgColor] as CFArray,
                locations: [0, 1]
            )
            blade.drawLinearGradient(shade!, start: CGPoint(x: x, y: inset.maxY - height), end: CGPoint(x: x, y: inset.maxY), options: [])
            blade.restoreGState()
        }
    }
}
