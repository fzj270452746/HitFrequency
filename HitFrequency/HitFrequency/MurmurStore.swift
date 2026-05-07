import Foundation

final class MurmurStore {
    private let nook = UserDefaults.standard
    private let alphaKey = "hf.alpha"
    private let betaKey = "hf.beta"
    private let historyKey = "hf.history"
    private let onboardKey = "hf.onboard"
    private let sampleKey = "hf.sample"

    func pullAlpha() -> LedgerSpec {
        decode(LedgerSpec.self, key: alphaKey) ?? LedgerSpec(feed: .slotKit, spins: 10_000, wager: 1.0, fence: .anyWin, seed: 748)
    }

    func pullBeta() -> LedgerSpec {
        decode(LedgerSpec.self, key: betaKey) ?? LedgerSpec(feed: .monteCarlo, spins: 50_000, wager: 1.2, fence: .profit, seed: 913)
    }

    func keep(_ spec: LedgerSpec, for lane: HearthLane) {
        let key = lane == .alpha ? alphaKey : betaKey
        encode(spec, key: key)
    }

    func pullHistory() -> [ArchiveRun] {
        decode([ArchiveRun].self, key: historyKey) ?? []
    }

    func keepHistory(_ history: [ArchiveRun]) {
        encode(Array(history.prefix(24)), key: historyKey)
    }

    func hasOnboarded() -> Bool {
        nook.bool(forKey: onboardKey)
    }

    func markOnboarded() {
        nook.set(true, forKey: onboardKey)
    }

    func pullSampleTitle() -> String? {
        nook.string(forKey: sampleKey)
    }

    func keepSampleTitle(_ value: String?) {
        nook.set(value, forKey: sampleKey)
    }

    private func encode<T: Encodable>(_ value: T, key: String) {
        guard let pouch = try? JSONEncoder().encode(value) else { return }
        nook.set(pouch, forKey: key)
    }

    private func decode<T: Decodable>(_ type: T.Type, key: String) -> T? {
        guard let pouch = nook.data(forKey: key) else { return nil }
        return try? JSONDecoder().decode(type, from: pouch)
    }
}
