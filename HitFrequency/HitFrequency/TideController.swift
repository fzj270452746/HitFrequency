import UIKit

final class TideController: NocturneController {
    private let bench: OrbitWorkbench
    private var pulse: ReveriePulse

    private let head = NimbusHeaderView()
    private let slabBand = FrostedSlab()
    private let badges = UIStackView()
    private let gapSlab = FrostedSlab()
    private let gapChart = GlyphHistogramView()
    private let timeSlab = FrostedSlab()
    private let timeChart = CometTimelineView()
    private let traits = UIStackView()

    init(bench: OrbitWorkbench) {
        self.bench = bench
        self.pulse = bench.pulse(for: .alpha)
        super.init(nibName: nil, bundle: nil)
        title = "Rhythm"
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        build()
        bindBench()
        redraw()
    }

    private func build() {
        head.eyebrow.text = "PLAYER FEEL"
        head.title.text = "Read both pacing drafts as session behavior."
        head.blurb.text = "Rhythm now mirrors the true A/B workspace instead of a one-off chart. Config A is shown first, with Config B used as the comparison partner in the board tab."
        rail.addArrangedSubview(head)

        badges.axis = .vertical
        badges.spacing = 10
        slabBand.addSubview(badges)
        badges.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            badges.topAnchor.constraint(equalTo: slabBand.topAnchor, constant: 18),
            badges.leadingAnchor.constraint(equalTo: slabBand.leadingAnchor, constant: 18),
            badges.trailingAnchor.constraint(equalTo: slabBand.trailingAnchor, constant: -18),
            badges.bottomAnchor.constraint(equalTo: slabBand.bottomAnchor, constant: -18)
        ])
        rail.addArrangedSubview(slabBand)

        let gapPile = chartPile(title: "Interval Distribution", subtitle: "Short gaps imply a more forgiving rhythm.", host: gapSlab)
        gapChart.heightAnchor.constraint(equalToConstant: 180).isActive = true
        gapPile.addArrangedSubview(gapChart)
        rail.addArrangedSubview(wrap(gapSlab, insets: .zero))

        let timePile = chartPile(title: "Win / Lose Timeline", subtitle: "Compressed strip from Config A for fast pacing review.", host: timeSlab)
        timeChart.heightAnchor.constraint(equalToConstant: 160).isActive = true
        timePile.addArrangedSubview(timeChart)
        rail.addArrangedSubview(wrap(timeSlab, insets: .zero))

        traits.axis = traitCollection.horizontalSizeClass == .regular ? .horizontal : .vertical
        traits.spacing = 14
        traits.distribution = .fillEqually
        rail.addArrangedSubview(traits)
    }

    private func bindBench() {
        NotificationCenter.default.addObserver(self, selector: #selector(oribitDidShift), name: .orbitWorkbenchDidShift, object: bench)
    }

    @objc private func oribitDidShift() {
        redraw()
    }

    private func redraw() {
        pulse = bench.pulse(for: .alpha)
        badges.arrangedSubviews.forEach {
            badges.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }

        let tints = [ChromaWardrobe.mint, ChromaWardrobe.azure, ChromaWardrobe.amber, ChromaWardrobe.flare]
        for (index, band) in pulse.bands.enumerated() {
            let badge = LiltBadgeView()
            badge.apply(label: band.label, value: String(format: "%.1f%%", band.hitRate * 100), tint: tints[index])
            badges.addArrangedSubview(badge)
        }

        gapChart.points = pulse.gapCurve.sorted(by: { $0.key < $1.key }).map { CGFloat($0.value) }
        timeChart.spins = Array(pulse.timeline.prefix(300))

        traits.arrangedSubviews.forEach {
            traits.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }
        [
            tile(clue: "Dry Rate", value: String(format: "%.1f%%", pulse.dryChance * 100), note: "Chance of long no-hit spans."),
            tile(clue: "Burst Rate", value: String(format: "%.1f%%", pulse.burstChance * 100), note: "Two-plus hits in close clusters."),
            tile(clue: "Recovery", value: String(format: "%.1f%%", pulse.recovery * 100), note: "How fast pacing recovers after cold runs.")
        ].forEach(traits.addArrangedSubview)
    }

    private func chartPile(title: String, subtitle: String, host: FrostedSlab) -> UIStackView {
        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = .systemFont(ofSize: 20, weight: .heavy)
        titleLabel.textColor = .white

        let subtitleLabel = UILabel()
        subtitleLabel.text = subtitle
        subtitleLabel.font = .systemFont(ofSize: 14, weight: .medium)
        subtitleLabel.textColor = ChromaWardrobe.ink
        subtitleLabel.numberOfLines = 0

        let pile = UIStackView(arrangedSubviews: [titleLabel, subtitleLabel])
        pile.axis = .vertical
        pile.spacing = 10
        host.addSubview(pile)
        pile.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            pile.topAnchor.constraint(equalTo: host.topAnchor, constant: 18),
            pile.leadingAnchor.constraint(equalTo: host.leadingAnchor, constant: 18),
            pile.trailingAnchor.constraint(equalTo: host.trailingAnchor, constant: -18),
            pile.bottomAnchor.constraint(equalTo: host.bottomAnchor, constant: -18)
        ])
        return pile
    }

    private func tile(clue: String, value: String, note: String) -> UIView {
        let tile = AxiomMetricTile()
        tile.apply(clue: clue, number: value, whisper: note)
        return tile
    }
}
