import Foundation
import UIKit

final class VaultScribe {
    private let hub = FileManager.default
    private let stamp = ISO8601DateFormatter()

    func stashJSON(bundle: ExportBundle) throws -> URL {
        let parchment = try JSONEncoder().encode(bundle)
        let url = den().appendingPathComponent("hit-frequency-\(slug()).json")
        try parchment.write(to: url)
        return url
    }

    func stashCSV(bundle: ExportBundle) throws -> URL {
        let rows = [
            "metric,config_a,config_b",
            "sample,\(bundle.sampleTitle ?? "Custom"),\(bundle.sampleTitle ?? "Custom")",
            "feed,\(bundle.alpha.feed.title),\(bundle.beta.feed.title)",
            "threshold,\(bundle.alpha.fence.title),\(bundle.beta.fence.title)",
            "spins,\(bundle.alpha.spins),\(bundle.beta.spins)",
            "wager,\(bundle.alpha.wager),\(bundle.beta.wager)",
            "hit_rate,\(bundle.alphaPulse.hitRate),\(bundle.betaPulse.hitRate)",
            "lose_rate,\(bundle.alphaPulse.loseRate),\(bundle.betaPulse.loseRate)",
            "avg_interval,\(bundle.alphaPulse.meanGap),\(bundle.betaPulse.meanGap)",
            "longest_dry,\(bundle.alphaPulse.longestDrySpell),\(bundle.betaPulse.longestDrySpell)",
            "longest_hot,\(bundle.alphaPulse.longestHotSpell),\(bundle.betaPulse.longestHotSpell)",
            "dry_rate,\(bundle.alphaPulse.dryChance),\(bundle.betaPulse.dryChance)",
            "burst_rate,\(bundle.alphaPulse.burstChance),\(bundle.betaPulse.burstChance)",
            "recovery,\(bundle.alphaPulse.recovery),\(bundle.betaPulse.recovery)"
        ]
        let url = den().appendingPathComponent("hit-frequency-\(slug()).csv")
        try rows.joined(separator: "\n").write(to: url, atomically: true, encoding: .utf8)
        return url
    }

    func stashPDF(bundle: ExportBundle) throws -> URL {
        let url = den().appendingPathComponent("hit-frequency-\(slug()).pdf")
        let page = CGRect(x: 0, y: 0, width: 612, height: 792)
        let renderer = UIGraphicsPDFRenderer(bounds: page)

        try renderer.writePDF(to: url) { lore in
            lore.beginPage()
            let title = "Hit Frequency Analyzer Report"
            let subtitle = "Prepared \(stamp.string(from: bundle.stamp))"
            let sample = "Sample: \(bundle.sampleTitle ?? "Custom Pair")"
            let lead = NSMutableParagraphStyle()
            lead.lineSpacing = 6

            title.draw(in: CGRect(x: 40, y: 36, width: 532, height: 28), withAttributes: [
                .font: UIFont.systemFont(ofSize: 26, weight: .heavy),
                .foregroundColor: UIColor.black
            ])

            subtitle.draw(in: CGRect(x: 40, y: 72, width: 532, height: 18), withAttributes: [
                .font: UIFont.systemFont(ofSize: 12, weight: .medium),
                .foregroundColor: UIColor.darkGray
            ])

            sample.draw(in: CGRect(x: 40, y: 92, width: 532, height: 18), withAttributes: [
                .font: UIFont.systemFont(ofSize: 13, weight: .semibold),
                .foregroundColor: UIColor.black
            ])

            let body = [
                block(title: "Config A", spec: bundle.alpha, pulse: bundle.alphaPulse),
                block(title: "Config B", spec: bundle.beta, pulse: bundle.betaPulse),
                historyBlock(history: bundle.history.prefix(6).map { $0 })
            ].joined(separator: "\n\n")

            body.draw(in: CGRect(x: 40, y: 132, width: 532, height: 620), withAttributes: [
                .font: UIFont.monospacedSystemFont(ofSize: 12, weight: .regular),
                .foregroundColor: UIColor.black,
                .paragraphStyle: lead
            ])
        }

        return url
    }

    private func block(title: String, spec: LedgerSpec, pulse: ReveriePulse) -> String {
        [
            title,
            "Feed: \(spec.feed.title)",
            "Threshold: \(spec.fence.title)",
            "Spins: \(spec.spins)",
            "Wager: \(String(format: "$%.2f", spec.wager))",
            "Seed: \(spec.seed)",
            "Hit Rate: \(String(format: "%.2f%%", pulse.hitRate * 100))",
            "Lose Rate: \(String(format: "%.2f%%", pulse.loseRate * 100))",
            "Avg Interval: \(String(format: "%.2f", pulse.meanGap))",
            "Longest Dry: \(pulse.longestDrySpell)",
            "Longest Hot: \(pulse.longestHotSpell)",
            "Dry Rate: \(String(format: "%.2f%%", pulse.dryChance * 100))",
            "Burst Rate: \(String(format: "%.2f%%", pulse.burstChance * 100))",
            "Recovery: \(String(format: "%.2f%%", pulse.recovery * 100))"
        ].joined(separator: "\n")
    }

    private func historyBlock(history: [ArchiveRun]) -> String {
        guard !history.isEmpty else { return "Saved Runs\nNo stored checkpoints yet." }

        let rows = history.enumerated().map { index, item in
            "\(index + 1). \(item.memo) | \(stamp.string(from: item.stamp)) | A \(String(format: "%.1f%%", item.alphaPulse.hitRate * 100)) | B \(String(format: "%.1f%%", item.betaPulse.hitRate * 100))"
        }
        return (["Saved Runs"] + rows).joined(separator: "\n")
    }

    private func den() -> URL {
        hub.urls(for: .documentDirectory, in: .userDomainMask).first ?? hub.temporaryDirectory
    }

    private func slug() -> String {
        String(Int(Date().timeIntervalSince1970))
    }
}
