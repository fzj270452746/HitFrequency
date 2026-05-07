import Foundation

extension Notification.Name {
    static let orbitWorkbenchDidShift = Notification.Name("orbitWorkbenchDidShift")
}

final class OrbitWorkbench {
    let forge = EmberForge()
    let scribe = VaultScribe()
    let store = MurmurStore()

    private(set) var alphaSpec: LedgerSpec
    private(set) var betaSpec: LedgerSpec
    private(set) var alphaPulse: ReveriePulse
    private(set) var betaPulse: ReveriePulse
    private(set) var history: [ArchiveRun]
    private(set) var sampleTitle: String?

    let samples: [SampleDraft] = [
        SampleDraft(
            title: "Neon Relay",
            blurb: "A live-ops sample with forgiving hits against a more profit-heavy control build.",
            alpha: LedgerSpec(feed: .slotKit, spins: 50_000, wager: 1.0, fence: .anyWin, seed: 748),
            beta: LedgerSpec(feed: .monteCarlo, spins: 50_000, wager: 1.0, fence: .profit, seed: 913)
        ),
        SampleDraft(
            title: "Orbit Hoard",
            blurb: "A volatile concept where interval pain is traded for larger breakout spikes.",
            alpha: LedgerSpec(feed: .slotKit, spins: 100_000, wager: 1.5, fence: .profit, seed: 1442),
            beta: LedgerSpec(feed: .importVault, spins: 100_000, wager: 1.5, fence: .mega, seed: 1681)
        ),
        SampleDraft(
            title: "Mint Harbor",
            blurb: "A softer pacing sample used to compare recovery behavior in shorter sessions.",
            alpha: LedgerSpec(feed: .importVault, spins: 10_000, wager: 0.8, fence: .anyWin, seed: 532),
            beta: LedgerSpec(feed: .slotKit, spins: 10_000, wager: 0.8, fence: .profit, seed: 611)
        )
    ]

    init() {
        alphaSpec = store.pullAlpha()
        betaSpec = store.pullBeta()
        alphaPulse = forge.brew(using: alphaSpec)
        betaPulse = forge.brew(using: betaSpec)
        history = store.pullHistory()
        sampleTitle = store.pullSampleTitle()
    }

    func spec(for lane: HearthLane) -> LedgerSpec {
        lane == .alpha ? alphaSpec : betaSpec
    }

    func pulse(for lane: HearthLane) -> ReveriePulse {
        lane == .alpha ? alphaPulse : betaPulse
    }

    func revise(_ spec: LedgerSpec, for lane: HearthLane) {
        if lane == .alpha {
            alphaSpec = spec
        } else {
            betaSpec = spec
        }
        store.keep(spec, for: lane)
        rebake(lane)
    }

    func rebake(_ lane: HearthLane) {
        if lane == .alpha {
            alphaPulse = forge.brew(using: alphaSpec)
        } else {
            betaPulse = forge.brew(using: betaSpec)
        }
        chirp()
    }

    func apply(sample: SampleDraft) {
        sampleTitle = sample.title
        alphaSpec = sample.alpha
        betaSpec = sample.beta
        store.keep(alphaSpec, for: .alpha)
        store.keep(betaSpec, for: .beta)
        store.keepSampleTitle(sample.title)
        alphaPulse = forge.brew(using: alphaSpec)
        betaPulse = forge.brew(using: betaSpec)
        chirp()
    }

    func captureCurrent(memo: String) {
        let cleanMemo = memo.trimmingCharacters(in: .whitespacesAndNewlines)
        let entry = ArchiveRun(
            id: UUID(),
            stamp: Date(),
            memo: cleanMemo.isEmpty ? "Untitled balancing checkpoint" : cleanMemo,
            sampleTitle: sampleTitle,
            alpha: alphaSpec,
            beta: betaSpec,
            alphaPulse: alphaPulse,
            betaPulse: betaPulse
        )
        history.insert(entry, at: 0)
        store.keepHistory(history)
        chirp()
    }

    func revive(_ entry: ArchiveRun, into lane: HearthLane) {
        let spec = lane == .alpha ? entry.alpha : entry.beta
        revise(spec, for: lane)
    }

    func makeBundle() -> ExportBundle {
        ExportBundle(
            stamp: Date(),
            sampleTitle: sampleTitle,
            alpha: alphaSpec,
            beta: betaSpec,
            alphaPulse: alphaPulse,
            betaPulse: betaPulse,
            history: history
        )
    }

    func hasOnboarded() -> Bool {
        store.hasOnboarded()
    }

    func markOnboarded() {
        store.markOnboarded()
    }

    private func chirp() {
        NotificationCenter.default.post(name: .orbitWorkbenchDidShift, object: self)
    }
}
