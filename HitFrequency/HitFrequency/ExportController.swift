import UIKit

final class ExportController: NocturneController {
    private let bench: OrbitWorkbench

    private let head = NimbusHeaderView()
    private let summarySlab = FrostedSlab()
    private let historySlab = FrostedSlab()
    private let summaryPile = UIStackView()
    private let historyPile = UIStackView()

    init(bench: OrbitWorkbench) {
        self.bench = bench
        super.init(nibName: nil, bundle: nil)
        title = "Export"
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
        head.eyebrow.text = "DELIVERY"
        head.title.text = "Export real reports and keep a readable checkpoint trail."
        head.blurb.text = "PDF, CSV, and JSON now ship from the live A/B workspace. Saved runs stay on device and can be revived back into either side."
        rail.addArrangedSubview(head)

        summaryPile.axis = .vertical
        summaryPile.spacing = 12
        summarySlab.addSubview(summaryPile)
        summaryPile.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            summaryPile.topAnchor.constraint(equalTo: summarySlab.topAnchor, constant: 18),
            summaryPile.leadingAnchor.constraint(equalTo: summarySlab.leadingAnchor, constant: 18),
            summaryPile.trailingAnchor.constraint(equalTo: summarySlab.trailingAnchor, constant: -18),
            summaryPile.bottomAnchor.constraint(equalTo: summarySlab.bottomAnchor, constant: -18)
        ])
        rail.addArrangedSubview(summarySlab)

        historyPile.axis = .vertical
        historyPile.spacing = 12
        historySlab.addSubview(historyPile)
        historyPile.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            historyPile.topAnchor.constraint(equalTo: historySlab.topAnchor, constant: 18),
            historyPile.leadingAnchor.constraint(equalTo: historySlab.leadingAnchor, constant: 18),
            historyPile.trailingAnchor.constraint(equalTo: historySlab.trailingAnchor, constant: -18),
            historyPile.bottomAnchor.constraint(equalTo: historySlab.bottomAnchor, constant: -18)
        ])
        rail.addArrangedSubview(historySlab)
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
            titleLabel("CURRENT REPORT"),
            row(title: "Sample", value: bench.sampleTitle ?? "Custom pair"),
            row(title: "Config A", value: "\(alphaSpec.feed.title) • \(percent(alpha.hitRate))"),
            row(title: "Config B", value: "\(betaSpec.feed.title) • \(percent(beta.hitRate))"),
            exportRail()
        ])

        var historyViews: [UIView] = [titleLabel("SAVED RUNS / REPORT HISTORY")]
        if bench.history.isEmpty {
            historyViews.append(emptyLine("No checkpoints yet. Save one from the analyzer tab and it will appear here."))
        } else {
            historyViews.append(contentsOf: bench.history.prefix(8).map(historyCard))
        }
        refill(historyPile, views: historyViews)
    }

    private func refill(_ pile: UIStackView, views: [UIView]) {
        pile.arrangedSubviews.forEach {
            pile.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }
        views.forEach(pile.addArrangedSubview)
    }

    private func exportRail() -> UIView {
        let pdf = RunePillButton(glyph: "▣", words: "Export PDF")
        pdf.addTarget(self, action: #selector(exportPDF), for: .touchUpInside)

        let csv = RunePillButton(glyph: "≋", words: "Export CSV")
        csv.addTarget(self, action: #selector(exportCSV), for: .touchUpInside)

        let json = RunePillButton(glyph: "{}", words: "Export JSON")
        json.addTarget(self, action: #selector(exportJSON), for: .touchUpInside)

        let pile = UIStackView(arrangedSubviews: [pdf, csv, json])
        pile.axis = .vertical
        pile.spacing = 10
        return pile
    }

    private func titleLabel(_ text: String) -> UIView {
        let label = UILabel()
        label.text = text
        label.font = .systemFont(ofSize: 12, weight: .bold)
        label.textColor = ChromaWardrobe.ink
        return label
    }

    private func emptyLine(_ text: String) -> UIView {
        let label = UILabel()
        label.text = text
        label.font = .systemFont(ofSize: 14, weight: .medium)
        label.textColor = .white
        label.numberOfLines = 0
        return label
    }

    private func historyCard(_ item: ArchiveRun) -> UIView {
        let slab = FrostedSlab(corner: 20)
        let title = UILabel()
        title.font = .systemFont(ofSize: 18, weight: .heavy)
        title.textColor = .white
        title.text = item.memo

        let stamp = UILabel()
        stamp.font = .systemFont(ofSize: 13, weight: .medium)
        stamp.textColor = ChromaWardrobe.ink
        stamp.numberOfLines = 0
        stamp.text = "\(readable(item.stamp)) • \(item.sampleTitle ?? "Custom")"

        let rates = UILabel()
        rates.font = .monospacedDigitSystemFont(ofSize: 13, weight: .bold)
        rates.textColor = .white
        rates.numberOfLines = 0
        rates.text = "A \(percent(item.alphaPulse.hitRate)) / B \(percent(item.betaPulse.hitRate))"

        let alpha = RunePillButton(glyph: "A", words: "Load To A")
        alpha.addAction(UIAction { [weak self] _ in
            self?.bench.revive(item, into: .alpha)
        }, for: .touchUpInside)

        let beta = RunePillButton(glyph: "B", words: "Load To B")
        beta.addAction(UIAction { [weak self] _ in
            self?.bench.revive(item, into: .beta)
        }, for: .touchUpInside)

        let buttons = UIStackView(arrangedSubviews: [alpha, beta])
        buttons.axis = traitCollection.horizontalSizeClass == .regular ? .horizontal : .vertical
        buttons.spacing = 10
        buttons.distribution = .fillEqually

        let pile = UIStackView(arrangedSubviews: [title, stamp, rates, buttons])
        pile.axis = .vertical
        pile.spacing = 12
        slab.addSubview(pile)
        pile.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            pile.topAnchor.constraint(equalTo: slab.topAnchor, constant: 16),
            pile.leadingAnchor.constraint(equalTo: slab.leadingAnchor, constant: 16),
            pile.trailingAnchor.constraint(equalTo: slab.trailingAnchor, constant: -16),
            pile.bottomAnchor.constraint(equalTo: slab.bottomAnchor, constant: -16)
        ])
        return slab
    }

    private func row(title: String, value: String) -> UIView {
        let left = UILabel()
        left.font = .systemFont(ofSize: 14, weight: .semibold)
        left.textColor = ChromaWardrobe.ink
        left.text = title

        let right = UILabel()
        right.font = .systemFont(ofSize: 16, weight: .bold)
        right.textColor = .white
        right.textAlignment = .right
        right.text = value
        right.numberOfLines = 0

        let row = UIStackView(arrangedSubviews: [left, UIView(), right])
        row.axis = .horizontal
        row.alignment = .center
        return row
    }

    @objc private func exportPDF() {
        share { try $0.stashPDF(bundle: bench.makeBundle()) }
    }

    @objc private func exportCSV() {
        share { try $0.stashCSV(bundle: bench.makeBundle()) }
    }

    @objc private func exportJSON() {
        share { try $0.stashJSON(bundle: bench.makeBundle()) }
    }

    private func share(_ block: (VaultScribe) throws -> URL) {
        do {
            let url = try block(bench.scribe)
            let share = QuillShareSheet(activityItems: [url], applicationActivities: nil)
            if let sheet = share.popoverPresentationController {
                sheet.sourceView = view
                sheet.sourceRect = CGRect(x: view.bounds.midX, y: view.bounds.midY, width: 1, height: 1)
            }
            present(share, animated: true)
        } catch {
            present(BespokeAlertController(headline: "Export failed", messageText: "The report could not be written right now. Try again after checking device storage."), animated: true)
        }
    }

    private func percent(_ value: Double) -> String {
        String(format: "%.1f%%", value * 100)
    }

    private func readable(_ value: Date) -> String {
        let lantern = DateFormatter()
        lantern.dateFormat = "MMM d, yyyy HH:mm"
        return lantern.string(from: value)
    }
}
