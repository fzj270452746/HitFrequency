import Foundation

enum HearthLane: Int, CaseIterable, Codable {
    case alpha
    case beta

    var title: String {
        switch self {
        case .alpha: return "Config A"
        case .beta: return "Config B"
        }
    }
}

struct LedgerSpec: Codable, Equatable {
    enum Feed: Int, CaseIterable, Codable {
        case slotKit
        case monteCarlo
        case importVault

        var title: String {
            switch self {
            case .slotKit: return "Slot Config"
            case .monteCarlo: return "Simulation"
            case .importVault: return "Import"
            }
        }
    }

    enum Fence: Int, CaseIterable, Codable {
        case anyWin
        case profit
        case mega

        var title: String {
            switch self {
            case .anyWin: return "Any Win"
            case .profit: return "Profit Win"
            case .mega: return "Mega Win"
            }
        }

        func passes(win: Double, wager: Double) -> Bool {
            switch self {
            case .anyWin: return win > 0
            case .profit: return win > wager
            case .mega: return win >= wager * 10
            }
        }
    }

    var feed: Feed
    var spins: Int
    var wager: Double
    var fence: Fence
    var seed: Int
}

struct DriftSpin: Codable, Equatable {
    let index: Int
    let win: Double
    let qualifies: Bool
}

struct FableBand: Codable, Equatable {
    let label: String
    let hitRate: Double
    let tally: Int
}

struct ReveriePulse: Codable, Equatable {
    let hitRate: Double
    let loseRate: Double
    let meanGap: Double
    let shortestGap: Int
    let longestDrySpell: Int
    let longestHotSpell: Int
    let dryChance: Double
    let burstChance: Double
    let recovery: Double
    let bands: [FableBand]
    let gapCurve: [Int: Int]
    let dryCurve: [Int: Int]
    let hotCurve: [Int: Int]
    let timeline: [DriftSpin]
}

struct ParityDeck: Equatable {
    let title: String
    let pulse: ReveriePulse
}

struct SampleDraft: Codable, Equatable {
    let title: String
    let blurb: String
    let alpha: LedgerSpec
    let beta: LedgerSpec
}

struct ArchiveRun: Codable, Equatable {
    let id: UUID
    let stamp: Date
    let memo: String
    let sampleTitle: String?
    let alpha: LedgerSpec
    let beta: LedgerSpec
    let alphaPulse: ReveriePulse
    let betaPulse: ReveriePulse
}

struct ExportBundle: Codable {
    let stamp: Date
    let sampleTitle: String?
    let alpha: LedgerSpec
    let beta: LedgerSpec
    let alphaPulse: ReveriePulse
    let betaPulse: ReveriePulse
    let history: [ArchiveRun]
}
