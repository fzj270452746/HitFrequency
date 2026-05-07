import UIKit

final class HarborOnboardingController: UIViewController {
    private let bench: OrbitWorkbench

    init(bench: OrbitWorkbench) {
        self.bench = bench
        super.init(nibName: nil, bundle: nil)
        modalPresentationStyle = .fullScreen
        modalTransitionStyle = .crossDissolve
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = ChromaWardrobe.voidInk

        let canvas = VelourCanvasView()
        canvas.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(canvas)

        let scroller = UIScrollView()
        scroller.showsVerticalScrollIndicator = false
        scroller.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scroller)

        let rail = UIStackView()
        rail.axis = .vertical
        rail.spacing = 18
        rail.translatesAutoresizingMaskIntoConstraints = false
        scroller.addSubview(rail)

        NSLayoutConstraint.activate([
            canvas.topAnchor.constraint(equalTo: view.topAnchor),
            canvas.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            canvas.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            canvas.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            scroller.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scroller.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scroller.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scroller.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            rail.topAnchor.constraint(equalTo: scroller.contentLayoutGuide.topAnchor, constant: 24),
            rail.leadingAnchor.constraint(equalTo: scroller.frameLayoutGuide.leadingAnchor, constant: 20),
            rail.trailingAnchor.constraint(equalTo: scroller.frameLayoutGuide.trailingAnchor, constant: -20),
            rail.bottomAnchor.constraint(equalTo: scroller.contentLayoutGuide.bottomAnchor, constant: -30)
        ])

        let head = NimbusHeaderView()
        head.eyebrow.text = "WELCOME"
        head.title.text = "Start with a sample project, then tune two real configs."
        head.blurb.text = "This app is built as a balancing workstation: analyzer, rhythm reading, A/B compare, and report delivery. Pick a starter pair or enter with the current workspace."
        rail.addArrangedSubview(head)

        let guide = FrostedSlab()
        let guidePile = UIStackView(arrangedSubviews: [
            line("1", "Use Analyzer to edit Config A or Config B."),
            line("2", "Save a checkpoint when the pair is worth keeping."),
            line("3", "Open Compare and Export to review or ship the report.")
        ])
        guidePile.axis = .vertical
        guidePile.spacing = 12
        guide.addSubview(guidePile)
        guidePile.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            guidePile.topAnchor.constraint(equalTo: guide.topAnchor, constant: 18),
            guidePile.leadingAnchor.constraint(equalTo: guide.leadingAnchor, constant: 18),
            guidePile.trailingAnchor.constraint(equalTo: guide.trailingAnchor, constant: -18),
            guidePile.bottomAnchor.constraint(equalTo: guide.bottomAnchor, constant: -18)
        ])
        rail.addArrangedSubview(guide)

        for draft in bench.samples {
            let slab = FrostedSlab()
            let title = UILabel()
            title.font = .systemFont(ofSize: 22, weight: .heavy)
            title.textColor = .white
            title.text = draft.title

            let blurb = UILabel()
            blurb.font = .systemFont(ofSize: 14, weight: .medium)
            blurb.textColor = ChromaWardrobe.ink
            blurb.numberOfLines = 0
            blurb.text = draft.blurb

            let spec = UILabel()
            spec.font = .monospacedDigitSystemFont(ofSize: 12, weight: .bold)
            spec.textColor = .white
            spec.numberOfLines = 0
            spec.text = "A \(draft.alpha.feed.title) / \(draft.alpha.fence.title) • B \(draft.beta.feed.title) / \(draft.beta.fence.title)"

            let cta = RunePillButton(glyph: "✦", words: "Use \(draft.title)")
            cta.addAction(UIAction { [weak self] _ in
                self?.bench.apply(sample: draft)
                self?.bench.markOnboarded()
                self?.dismiss(animated: true)
            }, for: .touchUpInside)

            let pile = UIStackView(arrangedSubviews: [title, blurb, spec, cta])
            pile.axis = .vertical
            pile.spacing = 12
            slab.addSubview(pile)
            pile.translatesAutoresizingMaskIntoConstraints = false
            NSLayoutConstraint.activate([
                pile.topAnchor.constraint(equalTo: slab.topAnchor, constant: 18),
                pile.leadingAnchor.constraint(equalTo: slab.leadingAnchor, constant: 18),
                pile.trailingAnchor.constraint(equalTo: slab.trailingAnchor, constant: -18),
                pile.bottomAnchor.constraint(equalTo: slab.bottomAnchor, constant: -18)
            ])
            rail.addArrangedSubview(slab)
        }

        let skip = RunePillButton(glyph: "→", words: "Enter Current Workspace")
        skip.addAction(UIAction { [weak self] _ in
            self?.bench.markOnboarded()
            self?.dismiss(animated: true)
        }, for: .touchUpInside)
        rail.addArrangedSubview(skip)
    }

    private func line(_ numeral: String, _ text: String) -> UIView {
        let badge = UILabel()
        badge.text = numeral
        badge.font = .monospacedDigitSystemFont(ofSize: 14, weight: .bold)
        badge.textAlignment = .center
        badge.textColor = .white
        badge.backgroundColor = ChromaWardrobe.azure.withAlphaComponent(0.35)
        badge.layer.cornerRadius = 14
        badge.layer.cornerCurve = .continuous
        badge.clipsToBounds = true
        badge.widthAnchor.constraint(equalToConstant: 28).isActive = true
        badge.heightAnchor.constraint(equalToConstant: 28).isActive = true

        let note = UILabel()
        note.text = text
        note.font = .systemFont(ofSize: 14, weight: .medium)
        note.textColor = .white
        note.numberOfLines = 0

        let row = UIStackView(arrangedSubviews: [badge, note])
        row.axis = .horizontal
        row.spacing = 12
        row.alignment = .top
        return row
    }
}
