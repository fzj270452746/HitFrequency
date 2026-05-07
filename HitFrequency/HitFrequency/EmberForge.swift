import Foundation

final class EmberForge {
    func brew(using spec: LedgerSpec) -> ReveriePulse {
        var mote = IvoryRandom(seed: UInt64(max(spec.seed, 1)))
        var chronicle: [DriftSpin] = []
        chronicle.reserveCapacity(spec.spins)

        var hitCount = 0
        var dryCount = 0
        var hitStreak = 0
        var dryStreak = 0
        var longestDrySpell = 0
        var longestHotSpell = 0
        var previousHitIndex: Int?
        var gaps: [Int] = []
        var gapCurve: [Int: Int] = [:]
        var dryCurve: [Int: Int] = [:]
        var hotCurve: [Int: Int] = [:]

        var small = 0
        var medium = 0
        var big = 0
        var mega = 0

        for index in 0..<spec.spins {
            let payout = spinPayout(using: spec, mote: &mote)
            let qualifies = spec.fence.passes(win: payout, wager: spec.wager)
            chronicle.append(DriftSpin(index: index, win: payout, qualifies: qualifies))

            if qualifies {
                hitCount += 1
                hitStreak += 1
                if dryStreak > 0 {
                    dryCurve[dryStreak, default: 0] += 1
                }
                longestHotSpell = max(longestHotSpell, hitStreak)
                if let previousHitIndex {
                    let gap = index - previousHitIndex
                    gaps.append(gap)
                    gapCurve[gap, default: 0] += 1
                }
                previousHitIndex = index
                dryStreak = 0
                tier(payout, wager: spec.wager, small: &small, medium: &medium, big: &big, mega: &mega)
            } else {
                dryCount += 1
                dryStreak += 1
                if hitStreak > 0 {
                    hotCurve[hitStreak, default: 0] += 1
                }
                longestDrySpell = max(longestDrySpell, dryStreak)
                hitStreak = 0
            }
        }

        if dryStreak > 0 {
            dryCurve[dryStreak, default: 0] += 1
        }
        if hitStreak > 0 {
            hotCurve[hitStreak, default: 0] += 1
        }

        let total = Double(max(spec.spins, 1))
        let meanGap = gaps.isEmpty ? 0 : Double(gaps.reduce(0, +)) / Double(gaps.count)
        let shortestGap = gaps.min() ?? 0
        let dryChance = total == 0 ? 0 : Double(dryCurve.filter { $0.key >= 12 }.map(\.value).reduce(0, +)) / total
        let burstChance = total == 0 ? 0 : Double(hotCurve.filter { $0.key >= 2 }.map(\.value).reduce(0, +)) / total
        let recovery = 1 - min(Double(longestDrySpell) / total, 1)

        let bands = [
            FableBand(label: "Small", hitRate: Double(small) / total, tally: small),
            FableBand(label: "Medium", hitRate: Double(medium) / total, tally: medium),
            FableBand(label: "Big", hitRate: Double(big) / total, tally: big),
            FableBand(label: "Mega", hitRate: Double(mega) / total, tally: mega)
        ]

        return ReveriePulse(
            hitRate: Double(hitCount) / total,
            loseRate: Double(dryCount) / total,
            meanGap: meanGap,
            shortestGap: shortestGap,
            longestDrySpell: longestDrySpell,
            longestHotSpell: longestHotSpell,
            dryChance: dryChance,
            burstChance: burstChance,
            recovery: recovery,
            bands: bands,
            gapCurve: gapCurve,
            dryCurve: dryCurve,
            hotCurve: hotCurve,
            timeline: chronicle
        )
    }

    private func spinPayout(using spec: LedgerSpec, mote: inout IvoryRandom) -> Double {
        let signal = mote.unit()
        let base: Double

        switch spec.feed {
        case .slotKit:
            switch signal {
            case ..<0.52: base = 0
            case ..<0.78: base = spec.wager * mote.pick(in: 0.6...1.8)
            case ..<0.93: base = spec.wager * mote.pick(in: 2.1...6.7)
            case ..<0.985: base = spec.wager * mote.pick(in: 7.8...18.4)
            default: base = spec.wager * mote.pick(in: 19.0...88.0)
            }
        case .monteCarlo:
            switch signal {
            case ..<0.59: base = 0
            case ..<0.83: base = spec.wager * mote.pick(in: 0.4...1.4)
            case ..<0.95: base = spec.wager * mote.pick(in: 1.7...4.9)
            case ..<0.992: base = spec.wager * mote.pick(in: 5.5...14.2)
            default: base = spec.wager * mote.pick(in: 14.8...66.0)
            }
        case .importVault:
            switch signal {
            case ..<0.49: base = 0
            case ..<0.76: base = spec.wager * mote.pick(in: 0.8...2.0)
            case ..<0.9: base = spec.wager * mote.pick(in: 2.4...8.5)
            case ..<0.98: base = spec.wager * mote.pick(in: 8.8...24.0)
            default: base = spec.wager * mote.pick(in: 24.0...120.0)
            }
        }

        let drift = mote.pick(in: 0.94...1.08)
        return (base * drift * 100).rounded() / 100
    }

    private func tier(_ payout: Double, wager: Double, small: inout Int, medium: inout Int, big: inout Int, mega: inout Int) {
        if payout < wager * 2 {
            small += 1
        } else if payout < wager * 10 {
            medium += 1
        } else if payout < wager * 50 {
            big += 1
        } else {
            mega += 1
        }
    }
}

private struct IvoryRandom {
    private var seed: UInt64

    init(seed: UInt64) {
        self.seed = seed == 0 ? 1 : seed
    }

    mutating func next() -> UInt64 {
        seed ^= seed << 13
        seed ^= seed >> 7
        seed ^= seed << 17
        return seed
    }

    mutating func unit() -> Double {
        Double(next() % 10_000) / 10_000
    }

    mutating func pick(in range: ClosedRange<Double>) -> Double {
        range.lowerBound + unit() * (range.upperBound - range.lowerBound)
    }
}
