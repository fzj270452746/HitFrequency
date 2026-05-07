import UIKit

final class ParityController: NocturneController {
    private let bench: OrbitWorkbench

    private let head = NimbusHeaderView()
    private let summarySlab = FrostedSlab()
    private let detailSlab = FrostedSlab()
    private let summaryPile = UIStackView()
    private let detailPile = UIStackView()

    init(bench: OrbitWorkbench) {
        self.bench = bench
        super.init(nibName: nil, bundle: nil)
        title = "Compare"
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
        head.eyebrow.text = "PARITY BOARD"
        head.title.text = "Compare true Config A and Config B before they ship."
        head.blurb.text = "This board is no longer a fabricated baseline. Every figure below is calculated from the two real drafts currently held in the analyzer."
        rail.addArrangedSubview(head)

        summaryPile.axis = .vertical
        summaryPile.spacing = 10
        summarySlab.addSubview(summaryPile)
        summaryPile.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            summaryPile.topAnchor.constraint(equalTo: summarySlab.topAnchor, constant: 18),
            summaryPile.leadingAnchor.constraint(equalTo: summarySlab.leadingAnchor, constant: 18),
            summaryPile.trailingAnchor.constraint(equalTo: summarySlab.trailingAnchor, constant: -18),
            summaryPile.bottomAnchor.constraint(equalTo: summarySlab.bottomAnchor, constant: -18)
        ])
        rail.addArrangedSubview(summarySlab)

        detailPile.axis = .vertical
        detailPile.spacing = 10
        detailSlab.addSubview(detailPile)
        detailPile.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            detailPile.topAnchor.constraint(equalTo: detailSlab.topAnchor, constant: 18),
            detailPile.leadingAnchor.constraint(equalTo: detailSlab.leadingAnchor, constant: 18),
            detailPile.trailingAnchor.constraint(equalTo: detailSlab.trailingAnchor, constant: -18),
            detailPile.bottomAnchor.constraint(equalTo: detailSlab.bottomAnchor, constant: -18)
        ])
        rail.addArrangedSubview(detailSlab)
    }

    private func bindBench() {
        NotificationCenter.default.addObserver(self, selector: #selector(oribitDidShift), name: .orbitWorkbenchDidShift, object: bench)
    }

    @objc private func oribitDidShift() {
        redraw()
    }

    private func redraw() {
        let alpha = bench.pulse(for: .alpha)
        let beta = bench.pulse(for: .beta)
        let alphaSpec = bench.spec(for: .alpha)
        let betaSpec = bench.spec(for: .beta)

        refill(summaryPile, views: [
            titleRow("ACTIVE PAIR", value: bench.sampleTitle ?? "Custom A/B"),
            dualRow(title: "Feed", alpha: alphaSpec.feed.title, beta: betaSpec.feed.title),
            dualRow(title: "Threshold", alpha: alphaSpec.fence.title, beta: betaSpec.fence.title),
            dualRow(title: "Spins", alpha: "\(alphaSpec.spins)", beta: "\(betaSpec.spins)"),
            dualRow(title: "Wager", alpha: cash(alphaSpec.wager), beta: cash(betaSpec.wager))
        ])

        refill(detailPile, views: [
            titleRow("LIVE DELTA", value: verdict(alpha: alpha.hitRate, beta: beta.hitRate, label: "Hit rate")),
            triRow(title: "Hit Rate", alpha: percent(alpha.hitRate), beta: percent(beta.hitRate), delta: signed(beta.hitRate - alpha.hitRate, suffix: "pp")),
            triRow(title: "Avg Interval", alpha: one(alpha.meanGap), beta: one(beta.meanGap), delta: signed(alpha.meanGap - beta.meanGap, suffix: "")),
            triRow(title: "Longest Dry", alpha: "\(alpha.longestDrySpell)", beta: "\(beta.longestDrySpell)", delta: "\(beta.longestDrySpell - alpha.longestDrySpell)"),
            triRow(title: "Burst Rate", alpha: percent(alpha.burstChance), beta: percent(beta.burstChance), delta: signed(beta.burstChance - alpha.burstChance, suffix: "pp")),
            triRow(title: "Recovery", alpha: percent(alpha.recovery), beta: percent(beta.recovery), delta: signed(beta.recovery - alpha.recovery, suffix: "pp"))
        ])
    }

    private func refill(_ pile: UIStackView, views: [UIView]) {
        pile.arrangedSubviews.forEach {
            pile.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }
        views.forEach(pile.addArrangedSubview)
    }

    private func titleRow(_ title: String, value: String) -> UIView {
        let left = UILabel()
        left.font = .systemFont(ofSize: 12, weight: .bold)
        left.textColor = ChromaWardrobe.ink
        left.text = title

        let right = UILabel()
        right.font = .systemFont(ofSize: 18, weight: .heavy)
        right.textColor = .white
        right.textAlignment = .right
        right.text = value

        let row = UIStackView(arrangedSubviews: [left, UIView(), right])
        row.axis = .horizontal
        row.alignment = .center
        return row
    }

    private func dualRow(title: String, alpha: String, beta: String) -> UIView {
        triShell(title: title, alpha: alpha, beta: beta, delta: "")
    }

    private func triRow(title: String, alpha: String, beta: String, delta: String) -> UIView {
        triShell(title: title, alpha: alpha, beta: beta, delta: delta)
    }

    private func triShell(title: String, alpha: String, beta: String, delta: String) -> UIView {
        let row = UIStackView()
        row.axis = .vertical
        row.spacing = 6

        let top = UILabel()
        top.font = .systemFont(ofSize: 14, weight: .semibold)
        top.textColor = ChromaWardrobe.ink
        top.text = title

        let values = UIStackView(arrangedSubviews: [
            chip("A \(alpha)", tint: ChromaWardrobe.azure),
            chip("B \(beta)", tint: ChromaWardrobe.flare),
            chip(delta.isEmpty ? "Δ -" : "Δ \(delta)", tint: ChromaWardrobe.mint)
        ])
        values.axis = .horizontal
        values.spacing = 8
        values.distribution = .fillEqually

        row.addArrangedSubview(top)
        row.addArrangedSubview(values)
        return row
    }

    private func chip(_ text: String, tint: UIColor) -> UIView {
        let label = UILabel()
        label.text = text
        label.textAlignment = .center
        label.font = .monospacedDigitSystemFont(ofSize: 13, weight: .bold)
        label.textColor = .white

        let shell = UIView()
        shell.backgroundColor = tint.withAlphaComponent(0.18)
        shell.layer.cornerRadius = 14
        shell.layer.cornerCurve = .continuous
        shell.layer.borderWidth = 1
        shell.layer.borderColor = tint.withAlphaComponent(0.45).cgColor
        shell.addSubview(label)
        label.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: shell.topAnchor, constant: 12),
            label.leadingAnchor.constraint(equalTo: shell.leadingAnchor, constant: 10),
            label.trailingAnchor.constraint(equalTo: shell.trailingAnchor, constant: -10),
            label.bottomAnchor.constraint(equalTo: shell.bottomAnchor, constant: -12)
        ])
        return shell
    }

    private func percent(_ value: Double) -> String {
        String(format: "%.1f%%", value * 100)
    }

    private func one(_ value: Double) -> String {
        String(format: "%.1f", value)
    }

    private func signed(_ value: Double, suffix: String) -> String {
        let scaled = suffix == "pp" ? value * 100 : value
        let sign = scaled >= 0 ? "+" : ""
        return "\(sign)\(String(format: "%.1f", scaled))\(suffix)"
    }

    private func cash(_ value: Double) -> String {
        String(format: "$%.2f", value)
    }

    private func verdict(alpha: Double, beta: Double, label: String) -> String {
        if beta > alpha {
            return "Config B leads \(label.lowercased())"
        }
        if alpha > beta {
            return "Config A leads \(label.lowercased())"
        }
        return "Configs are tied on \(label.lowercased())"
    }
}
