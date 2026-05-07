import UIKit

final class AtlasController: NocturneController {
    private let bench: OrbitWorkbench
    private var lane: HearthLane = .alpha
    private var pulse: ReveriePulse

    private let head = NimbusHeaderView()
    private let lanePick = UISegmentedControl(items: HearthLane.allCases.map(\.title))
    private let feedPick = UISegmentedControl(items: LedgerSpec.Feed.allCases.map(\.title))
    private let fencePick = UISegmentedControl(items: LedgerSpec.Fence.allCases.map(\.title))
    private let spinDial = UISlider()
    private let wagerDial = UISlider()
    private let seedField = UITextField()
    private let memoField = UITextField()
    private let leadTile = AxiomMetricTile()
    private let gapTile = AxiomMetricTile()
    private let dryTile = AxiomMetricTile()
    private let spinValue = UILabel()
    private let wagerValue = UILabel()
    private let sampleMark = UILabel()

    init(bench: OrbitWorkbench) {
        self.bench = bench
        self.pulse = bench.pulse(for: .alpha)
        super.init(nibName: nil, bundle: nil)
        title = "Analyzer"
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
        navigationItem.largeTitleDisplayMode = .never

        head.title.text = "Build two balancing directions without losing the thread."
        head.blurb.text = "Run Config A and Config B as real working drafts, drop checkpoints into history, and keep the export/report path attached to the same session."
        rail.addArrangedSubview(head)

        let sampleSlab = FrostedSlab()
        rail.addArrangedSubview(sampleSlab)

        let sampleTitle = UILabel()
        sampleTitle.text = "SAMPLE PROJECTS"
        sampleTitle.font = .systemFont(ofSize: 12, weight: .bold)
        sampleTitle.textColor = ChromaWardrobe.ink

        sampleMark.font = .systemFont(ofSize: 14, weight: .semibold)
        sampleMark.textColor = .white
        sampleMark.numberOfLines = 0

        let sampleRail = UIStackView()
        sampleRail.axis = .vertical
        sampleRail.spacing = 10

        for draft in bench.samples {
            let stud = RunePillButton(glyph: "✦", words: draft.title)
            stud.addAction(UIAction { [weak self] _ in
                self?.bench.apply(sample: draft)
            }, for: .touchUpInside)
            sampleRail.addArrangedSubview(stud)
        }

        let samplePile = UIStackView(arrangedSubviews: [sampleTitle, sampleMark, sampleRail])
        samplePile.axis = .vertical
        samplePile.spacing = 14
        sampleSlab.addSubview(samplePile)
        samplePile.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            samplePile.topAnchor.constraint(equalTo: sampleSlab.topAnchor, constant: 18),
            samplePile.leadingAnchor.constraint(equalTo: sampleSlab.leadingAnchor, constant: 18),
            samplePile.trailingAnchor.constraint(equalTo: sampleSlab.trailingAnchor, constant: -18),
            samplePile.bottomAnchor.constraint(equalTo: sampleSlab.bottomAnchor, constant: -18)
        ])

        let controls = FrostedSlab()
        rail.addArrangedSubview(controls)

        let laneRow = labeled(title: "Editing", control: lanePick)
        let feedRow = labeled(title: "Input Feed", control: feedPick)
        let fenceRow = labeled(title: "Threshold", control: fencePick)

        spinDial.minimumValue = 10_000
        spinDial.maximumValue = 1_000_000
        spinDial.addTarget(self, action: #selector(spinMoved), for: .valueChanged)
        let spinRow = labeled(title: "Spins", control: spinDial, mirror: spinValue)

        wagerDial.minimumValue = 0.5
        wagerDial.maximumValue = 10
        wagerDial.addTarget(self, action: #selector(wagerMoved), for: .valueChanged)
        let wagerRow = labeled(title: "Bet Size", control: wagerDial, mirror: wagerValue)

        seedField.borderStyle = .none
        seedField.keyboardType = .numberPad
        seedField.autocorrectionType = .no
        seedField.textColor = .white
        seedField.font = .monospacedDigitSystemFont(ofSize: 16, weight: .semibold)
        seedField.backgroundColor = ChromaWardrobe.paper.withAlphaComponent(0.07)
        seedField.layer.cornerRadius = 14
        seedField.setLeftPadding(14)
        seedField.heightAnchor.constraint(equalToConstant: 48).isActive = true
        let seedWrap = labeled(title: "Seed", control: seedField)

        memoField.borderStyle = .none
        memoField.autocorrectionType = .no
        memoField.textColor = .white
        memoField.font = .systemFont(ofSize: 15, weight: .medium)
        memoField.backgroundColor = ChromaWardrobe.paper.withAlphaComponent(0.07)
        memoField.layer.cornerRadius = 14
        memoField.setLeftPadding(14)
        memoField.placeholder = "Checkpoint label"
        memoField.attributedPlaceholder = NSAttributedString(
            string: "Checkpoint label",
            attributes: [.foregroundColor: ChromaWardrobe.ink]
        )
        memoField.heightAnchor.constraint(equalToConstant: 48).isActive = true
        let memoWrap = labeled(title: "Saved Run Memo", control: memoField)

        lanePick.selectedSegmentIndex = lane.rawValue
        feedPick.addTarget(self, action: #selector(recast), for: .valueChanged)
        fencePick.addTarget(self, action: #selector(recast), for: .valueChanged)
        lanePick.addTarget(self, action: #selector(swapLane), for: .valueChanged)

        let pile = UIStackView(arrangedSubviews: [laneRow, feedRow, fenceRow, spinRow, wagerRow, seedWrap, memoWrap])
        pile.axis = .vertical
        pile.spacing = 18
        controls.addSubview(pile)
        pile.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            pile.topAnchor.constraint(equalTo: controls.topAnchor, constant: 18),
            pile.leadingAnchor.constraint(equalTo: controls.leadingAnchor, constant: 18),
            pile.trailingAnchor.constraint(equalTo: controls.trailingAnchor, constant: -18),
            pile.bottomAnchor.constraint(equalTo: controls.bottomAnchor, constant: -18)
        ])

        let metrics = UIStackView(arrangedSubviews: [leadTile, gapTile, dryTile])
        metrics.axis = traitCollection.horizontalSizeClass == .regular ? .horizontal : .vertical
        metrics.spacing = 14
        metrics.distribution = .fillEqually
        rail.addArrangedSubview(metrics)

        let run = RunePillButton(glyph: "⚙︎", words: "Run Current Config")
        run.addTarget(self, action: #selector(runPulse), for: .touchUpInside)

        let save = RunePillButton(glyph: "✳︎", words: "Save Pair To History")
        save.addTarget(self, action: #selector(savePair), for: .touchUpInside)

        let actionRail = UIStackView(arrangedSubviews: [run, save])
        actionRail.axis = .vertical
        actionRail.spacing = 12
        rail.addArrangedSubview(actionRail)
    }

    private func bindBench() {
        NotificationCenter.default.addObserver(self, selector: #selector(oribitDidShift), name: .orbitWorkbenchDidShift, object: bench)
    }

    @objc private func oribitDidShift() {
        redraw()
    }

    private func redraw() {
        let spec = bench.spec(for: lane)
        pulse = bench.pulse(for: lane)
        feedPick.selectedSegmentIndex = spec.feed.rawValue
        fencePick.selectedSegmentIndex = spec.fence.rawValue
        syncControls(spec)
        applyPulse()
        sampleMark.text = bench.sampleTitle ?? "Custom pair active"
    }

    private func labeled(title: String, control: UIView, mirror: UILabel? = nil) -> UIView {
        let titleLabel = UILabel()
        titleLabel.text = title.uppercased()
        titleLabel.font = .systemFont(ofSize: 12, weight: .bold)
        titleLabel.textColor = ChromaWardrobe.ink

        let crown = UIStackView()
        crown.axis = .horizontal
        crown.alignment = .center
        crown.addArrangedSubview(titleLabel)
        if let mirror {
            mirror.font = .monospacedDigitSystemFont(ofSize: 13, weight: .bold)
            mirror.textColor = .white
            crown.addArrangedSubview(UIView())
            crown.addArrangedSubview(mirror)
        }

        let box = UIStackView(arrangedSubviews: [crown, control])
        box.axis = .vertical
        box.spacing = 8
        return box
    }

    private func syncControls(_ spec: LedgerSpec) {
        spinDial.value = Float(spec.spins)
        wagerDial.value = Float(spec.wager)
        seedField.text = "\(spec.seed)"
        spinValue.text = compactSpins(spec.spins)
        wagerValue.text = String(format: "$%.2f", spec.wager)
    }

    private func applyPulse() {
        leadTile.apply(clue: "Hit Rate", number: percent(pulse.hitRate), whisper: "Overall winning frequency for the active threshold.")
        gapTile.apply(clue: "Avg Interval", number: String(format: "%.1f", pulse.meanGap), whisper: "Average spin distance between qualified wins.")
        dryTile.apply(clue: "Max Dry Streak", number: "\(pulse.longestDrySpell)", whisper: "Longest sequence that misses the threshold.")
    }

    @objc private func swapLane() {
        lane = HearthLane(rawValue: lanePick.selectedSegmentIndex) ?? .alpha
        redraw()
    }

    @objc private func spinMoved() {
        var spec = bench.spec(for: lane)
        let raw = Int(spinDial.value / 10_000) * 10_000
        spec.spins = max(10_000, raw)
        spinValue.text = compactSpins(spec.spins)
        bench.revise(spec, for: lane)
    }

    @objc private func wagerMoved() {
        var spec = bench.spec(for: lane)
        spec.wager = (Double(wagerDial.value) * 100).rounded() / 100
        wagerValue.text = String(format: "$%.2f", spec.wager)
        bench.revise(spec, for: lane)
    }

    @objc private func recast() {
        var spec = bench.spec(for: lane)
        spec.feed = LedgerSpec.Feed(rawValue: feedPick.selectedSegmentIndex) ?? .slotKit
        spec.fence = LedgerSpec.Fence(rawValue: fencePick.selectedSegmentIndex) ?? .anyWin
        bench.revise(spec, for: lane)
    }

    @objc private func runPulse() {
        view.endEditing(true)
        var spec = bench.spec(for: lane)
        spec.seed = Int(seedField.text ?? "") ?? spec.seed
        bench.revise(spec, for: lane)

        let fresh = bench.pulse(for: lane)
        let whisper = "\(lane.title) landed \(percent(fresh.hitRate)) hit rate with \(fresh.longestDrySpell) dry spins at worst. The compare and export tabs now use this refreshed run."
        present(BespokeAlertController(headline: "Config rebuilt", messageText: whisper), animated: true)
    }

    @objc private func savePair() {
        view.endEditing(true)
        bench.captureCurrent(memo: memoField.text ?? "")
        memoField.text = nil
        present(BespokeAlertController(headline: "Checkpoint saved", messageText: "The current A/B pair was written into report history and can now be revived or exported from the delivery tab."), animated: true)
    }

    private func percent(_ value: Double) -> String {
        String(format: "%.1f%%", value * 100)
    }

    private func compactSpins(_ value: Int) -> String {
        if value >= 1_000_000 { return "1M" }
        return "\(value / 1_000)k"
    }
}

private extension UITextField {
    func setLeftPadding(_ value: CGFloat) {
        let spacer = UIView(frame: CGRect(x: 0, y: 0, width: value, height: 1))
        leftView = spacer
        leftViewMode = .always
    }
}
