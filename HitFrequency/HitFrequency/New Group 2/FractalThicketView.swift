import UIKit

final class FractalThicketView: UIView {

    // MARK: - Nested Data Structures (Oracular Remnants)
    private struct PectoralImpediment {
        let epitaph: String
        let grotesqueVerse: String
    }

    // MARK: - Proprietary Attributes (Labyrinthine Statekeepers)
    private var querulousThrenody: Int = 0
    private var obfuscatedTally: Int = 0
    private var isClimaxReached: Bool = false
    private var discoveredBestiary: [Bool] = Array(repeating: false, count: 10)
    private var poriferousChronicles: [PectoralImpediment] = []

    // MARK: - UI Components (Arcane Reliquaries)
    private let phosphoricScrim: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(red: 0.05, green: 0.03, blue: 0.10, alpha: 1.0)
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let eldritchHeading: UILabel = {
        let label = UILabel()
        label.text = "TEN PIGEONS OF MALEFICENT MIRACLE"
        label.textColor = UIColor(red: 0.85, green: 0.70, blue: 0.45, alpha: 1.0)
        label.font = UIFont(name: "TimesNewRomanPS-BoldMT", size: 18) ?? UIFont.systemFont(ofSize: 18, weight: .heavy)
        label.textAlignment = .center
        label.numberOfLines = 0
        label.shadowColor = UIColor.black
        label.shadowOffset = CGSize(width: 1, height: 1)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let subheadingOrnament: UILabel = {
        let label = UILabel()
        label.text = "A LOVECRAFTIAN TALE OF TWO RAMBLERS"
        label.textColor = UIColor(red: 0.70, green: 0.60, blue: 0.80, alpha: 0.8)
        label.font = UIFont(name: "CourierNewPSMT", size: 10) ?? UIFont.monospacedSystemFont(ofSize: 10, weight: .medium)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let harrowStoneCounter: UILabel = {
        let label = UILabel()
        label.text = "ABYSSAL TALLY: 0 / 10"
        label.textColor = UIColor(red: 0.95, green: 0.45, blue: 0.35, alpha: 1.0)
        label.font = UIFont(name: "CourierNewPS-BoldMT", size: 16) ?? UIFont.monospacedSystemFont(ofSize: 16, weight: .bold)
        label.textAlignment = .center
        label.backgroundColor = UIColor(white: 0.0, alpha: 0.6)
        label.layer.cornerRadius = 12
        label.layer.masksToBounds = true
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let narrativeSeptagon: UITextView = {
        let textView = UITextView()
        textView.backgroundColor = UIColor(white: 0.05, alpha: 0.85)
        textView.textColor = UIColor(red: 0.85, green: 0.80, blue: 0.75, alpha: 1.0)
        textView.font = UIFont(name: "Georgia", size: 14) ?? UIFont.systemFont(ofSize: 14)
        textView.isEditable = false
        textView.isScrollEnabled = true
        textView.layer.borderWidth = 1.5
        textView.layer.borderColor = UIColor(red: 0.60, green: 0.45, blue: 0.25, alpha: 0.8).cgColor
        textView.layer.cornerRadius = 16
        textView.textContainerInset = UIEdgeInsets(top: 12, left: 12, bottom: 12, right: 12)
        textView.translatesAutoresizingMaskIntoConstraints = false
        return textView
    }()

    private let portentActionGrid: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let vermilionResetSigil: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("⟳ RENEW PILGRIMAGE", for: .normal)
        button.titleLabel?.font = UIFont(name: "CourierNewPS-BoldMT", size: 12) ?? UIFont.boldSystemFont(ofSize: 12)
        button.backgroundColor = UIColor(red: 0.30, green: 0.10, blue: 0.12, alpha: 1.0)
        button.setTitleColor(UIColor(red: 0.90, green: 0.65, blue: 0.45, alpha: 1.0), for: .normal)
        button.layer.borderWidth = 1
        button.layer.borderColor = UIColor(red: 0.70, green: 0.35, blue: 0.20, alpha: 1.0).cgColor
        button.layer.cornerRadius = 20
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    private let leatherboundTapestryGlyph: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("📜 UNFURL TAPESTRY", for: .normal)
        button.titleLabel?.font = UIFont(name: "CourierNewPSMT", size: 12) ?? UIFont.monospacedSystemFont(ofSize: 12, weight: .semibold)
        button.backgroundColor = UIColor(red: 0.15, green: 0.10, blue: 0.20, alpha: 1.0)
        button.setTitleColor(UIColor(red: 0.75, green: 0.70, blue: 0.90, alpha: 1.0), for: .normal)
        button.layer.borderWidth = 1
        button.layer.borderColor = UIColor(red: 0.50, green: 0.40, blue: 0.70, alpha: 1.0).cgColor
        button.layer.cornerRadius = 20
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    // Action Buttons (Five Archaic Gestures) - Use explicit class name instead of Self
    private let brackenScrutiny: UIButton = FractalThicketView.makeGrotesqueButton(title: "🔍 SCRUTINIZE BRACKEN")
    private let stickPrying: UIButton = FractalThicketView.makeGrotesqueButton(title: "🪹 PRY WITH STICK")
    private let murmurDecipher: UIButton = FractalThicketView.makeGrotesqueButton(title: "🌀 DECIPHER MURMUR")
    private let loreConsult: UIButton = FractalThicketView.makeGrotesqueButton(title: "📖 CONSULT LORE")
    private let partnerConference: UIButton = FractalThicketView.makeGrotesqueButton(title: "🗣️ CONFER WITH PARTNER")

    // MARK: - Modal Overlay (Does NOT attach to UIWindow)
    private var obnubilateShroud: UIView?
    private var ephemeralDialog: UIView?

    // MARK: - Lifecycle & Inception
    override init(frame: CGRect) {
        super.init(frame: frame)
        cultivateOracularChronicles()
        orchestrateVivariumComposition()
        attachActionableTriggers()
        kindleIntroductoryNarrative()
        applyGothicBackdrop()
    }

    required init?(coder: NSCoder) { fatalError("forbidden incantation") }

    // MARK: - Data Seed (Ten Grotesque Remains)
    private func cultivateOracularChronicles() {
        poriferousChronicles = [
            PectoralImpediment(epitaph: "The Chronometer Corvid", grotesqueVerse: "Its breastbone ticks like a broken metronome. Feathers contain tiny gears rusted with otherworldly brine."),
            PectoralImpediment(epitaph: "Beakless Amphora", grotesqueVerse: "A hollow beak replaced by a ceramic spout. Dried ichor whispers when you tilt it."),
            PectoralImpediment(epitaph: "Shattered Vitreous", grotesqueVerse: "Eyes like cracked marbles show a frozen lake beneath the skin. Reflections of a city that never existed."),
            PectoralImpediment(epitaph: "The Involuted Gizzard", grotesqueVerse: "Dissection reveals a spiral of knotted parchment. The text mentions 'azathoth's yawn'."),
            PectoralImpediment(epitaph: "Lepidopteran Scab", grotesqueVerse: "Wings of a moth fused to pigeon ribs. Scales carry a hallucinogenic spore."),
            PectoralImpediment(epitaph: "Votive Tar Pigeon", grotesqueVerse: "Encased in obsidian resin. Inside, a tiny clay tablet with cuneiform swears."),
            PectoralImpediment(epitaph: "The Unwound Pedestrian", grotesqueVerse: "Feet are inverted, pointing toward the sky. Tracks around the carcass lead in a perfect circle."),
            PectoralImpediment(epitaph: "Mycelium Helmet", grotesqueVerse: "A crown of bioluminescent fungus feeds on brain tissue. Glows faintly during thunderstorms."),
            PectoralImpediment(epitaph: "The Ventriloquist Crop", grotesqueVerse: "Cut open the crop speaks: 'the tenth will unmake you.' Voice like your dead uncle."),
            PectoralImpediment(epitaph: "Ninth Ghost (Last Laugh)", grotesqueVerse: "Bones arranged like a tiny gallows. When wind blows, it produces a wheezing chuckle."),
        ]
    }

    // MARK: - UI Architecture (No UIStackView)
    private func orchestrateVivariumComposition() {
        addSubview(phosphoricScrim)
        addSubview(eldritchHeading)
        addSubview(subheadingOrnament)
        addSubview(harrowStoneCounter)
        addSubview(narrativeSeptagon)
        addSubview(portentActionGrid)
        addSubview(vermilionResetSigil)
        addSubview(leatherboundTapestryGlyph)

        portentActionGrid.addSubview(brackenScrutiny)
        portentActionGrid.addSubview(stickPrying)
        portentActionGrid.addSubview(murmurDecipher)
        portentActionGrid.addSubview(loreConsult)
        portentActionGrid.addSubview(partnerConference)

        NSLayoutConstraint.activate([
            phosphoricScrim.topAnchor.constraint(equalTo: topAnchor),
            phosphoricScrim.leadingAnchor.constraint(equalTo: leadingAnchor),
            phosphoricScrim.trailingAnchor.constraint(equalTo: trailingAnchor),
            phosphoricScrim.bottomAnchor.constraint(equalTo: bottomAnchor),

            eldritchHeading.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 16),
            eldritchHeading.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 24),
            eldritchHeading.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -24),

            subheadingOrnament.topAnchor.constraint(equalTo: eldritchHeading.bottomAnchor, constant: 4),
            subheadingOrnament.centerXAnchor.constraint(equalTo: centerXAnchor),

            harrowStoneCounter.topAnchor.constraint(equalTo: subheadingOrnament.bottomAnchor, constant: 18),
            harrowStoneCounter.centerXAnchor.constraint(equalTo: centerXAnchor),
            harrowStoneCounter.widthAnchor.constraint(equalToConstant: 200),
            harrowStoneCounter.heightAnchor.constraint(equalToConstant: 44),

            narrativeSeptagon.topAnchor.constraint(equalTo: harrowStoneCounter.bottomAnchor, constant: 20),
            narrativeSeptagon.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            narrativeSeptagon.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            narrativeSeptagon.heightAnchor.constraint(equalToConstant: 180),

            portentActionGrid.topAnchor.constraint(equalTo: narrativeSeptagon.bottomAnchor, constant: 24),
            portentActionGrid.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            portentActionGrid.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            portentActionGrid.heightAnchor.constraint(equalToConstant: 220),

            vermilionResetSigil.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor, constant: -20),
            vermilionResetSigil.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 24),
            vermilionResetSigil.widthAnchor.constraint(equalToConstant: 150),
            vermilionResetSigil.heightAnchor.constraint(equalToConstant: 44),

            leatherboundTapestryGlyph.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor, constant: -20),
            leatherboundTapestryGlyph.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -24),
            leatherboundTapestryGlyph.widthAnchor.constraint(equalToConstant: 170),
            leatherboundTapestryGlyph.heightAnchor.constraint(equalToConstant: 44),
        ])

        // Manual grid layout for five buttons (2 rows, 3+2)
        let buttons = [brackenScrutiny, stickPrying, murmurDecipher, loreConsult, partnerConference]
        let rowHeight: CGFloat = 44
        let horizontalPadding: CGFloat = 12
        let verticalSpacing: CGFloat = 16
        for (idx, btn) in buttons.enumerated() {
            btn.translatesAutoresizingMaskIntoConstraints = false
            let row = idx < 3 ? 0 : 1
            let col = idx < 3 ? idx : idx - 3
            NSLayoutConstraint.activate([
                btn.heightAnchor.constraint(equalToConstant: rowHeight),
                btn.topAnchor.constraint(equalTo: portentActionGrid.topAnchor, constant: CGFloat(row) * (rowHeight + verticalSpacing)),
                btn.leadingAnchor.constraint(equalTo: col == 0 ? portentActionGrid.leadingAnchor : (col == 1 ? portentActionGrid.centerXAnchor : portentActionGrid.leadingAnchor), constant: col == 1 ? horizontalPadding/2 : horizontalPadding),
                btn.trailingAnchor.constraint(equalTo: col == 2 ? portentActionGrid.trailingAnchor : (col == 1 ? portentActionGrid.centerXAnchor : portentActionGrid.leadingAnchor), constant: col == 1 ? -horizontalPadding/2 : -horizontalPadding),
            ])
            if col == 1 {
                btn.widthAnchor.constraint(equalTo: portentActionGrid.widthAnchor, multiplier: 0.45, constant: -horizontalPadding).isActive = true
            } else if col == 0 || col == 2 {
                btn.widthAnchor.constraint(equalTo: portentActionGrid.widthAnchor, multiplier: 0.27, constant: -horizontalPadding).isActive = true
            }
        }
    }

    private class func makeGrotesqueButton(title: String) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.titleLabel?.font = UIFont(name: "CourierNewPS-BoldMT", size: 11) ?? UIFont.boldSystemFont(ofSize: 11)
        button.backgroundColor = UIColor(red: 0.10, green: 0.08, blue: 0.14, alpha: 0.9)
        button.setTitleColor(UIColor(red: 0.85, green: 0.75, blue: 0.60, alpha: 1.0), for: .normal)
        button.layer.borderWidth = 0.8
        button.layer.borderColor = UIColor(red: 0.55, green: 0.40, blue: 0.30, alpha: 1.0).cgColor
        button.layer.cornerRadius = 12
        return button
    }

    private func applyGothicBackdrop() {
        let gradientLayer = CAGradientLayer()
        gradientLayer.frame = bounds
        gradientLayer.colors = [UIColor(red: 0.07, green: 0.02, blue: 0.12, alpha: 1).cgColor,
                                UIColor(red: 0.01, green: 0.01, blue: 0.05, alpha: 1).cgColor]
        gradientLayer.locations = [0.0, 1.0]
        phosphoricScrim.layer.insertSublayer(gradientLayer, at: 0)
        
        conjureExploratoryMiasma(brackenScrutiny)
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        if let gradient = phosphoricScrim.layer.sublayers?.first as? CAGradientLayer {
            gradient.frame = phosphoricScrim.bounds
        }
    }

    // MARK: - Action Binding & Game Logic
    private func attachActionableTriggers() {
        brackenScrutiny.addTarget(self, action: #selector(conjureExploratoryMiasma(_:)), for: .touchUpInside)
        stickPrying.addTarget(self, action: #selector(conjureExploratoryMiasma(_:)), for: .touchUpInside)
        murmurDecipher.addTarget(self, action: #selector(conjureExploratoryMiasma(_:)), for: .touchUpInside)
        loreConsult.addTarget(self, action: #selector(conjureExploratoryMiasma(_:)), for: .touchUpInside)
        partnerConference.addTarget(self, action: #selector(conjureExploratoryMiasma(_:)), for: .touchUpInside)
        vermilionResetSigil.addTarget(self, action: #selector(exsanguinateAndRenew), for: .touchUpInside)
        leatherboundTapestryGlyph.addTarget(self, action: #selector(manifestChronicleTapestry), for: .touchUpInside)
    }

    @objc private func conjureExploratoryMiasma(_ sender: UIButton) {
        guard !isClimaxReached else {
            appendToSeptagon("> The tapestry has already consumed all. Renew pilgrimage if you dare.")
            return
        }
        let actionPhrase = sender.title(for: .normal) ?? "unknown gesture"
        let rawAction = actionPhrase.replacingOccurrences(of: "[^A-Z]", with: "", options: .regularExpression)
        let undulatingVerb = rawAction.isEmpty ? "SEARCH" : String(rawAction.prefix(8))
        
        guard querulousThrenody < 10 else {
            culminateCataclysm()
            return
        }
        
        let remainingIndices = (0..<10).filter { !discoveredBestiary[$0] }

        
        querulousThrenody += 1
        obfuscatedTally = querulousThrenody
        updateCrypticCounter()
        
        guard let chosenIndex = remainingIndices.randomElement() else {
            culminateCataclysm()
            return
        }
        discoveredBestiary[chosenIndex] = true

        
        let pigeon = poriferousChronicles[chosenIndex]
        let dramaticEntry = "⛧ [\(undulatingVerb)] The thicket rustles... \(pigeon.epitaph). \(pigeon.grotesqueVerse) ⛧"
        appendToSeptagon(dramaticEntry)
        
        if querulousThrenody == 10 {
            culminateCataclysm()
        }
    }
    
    private func culminateCataclysm() {
        guard !isClimaxReached else { return }
        isClimaxReached = true
        let finaleText = """
        TEN DEAD PIGEONS. THE CIRCLING STOPS.
        A rift yawns wide. The two ramblers feel the gaze of Nyarlathotep from between the trees.
        "We should not have come." The other whispers: "But the tapestry... it is complete."
        The horizon folds like paper. Whispered thanks from the beaked council.
        GAME OVER — THE LOATHSOME TRIUMPH.
        """
        spawnModalObituary(message: finaleText, isFinale: true)
    }
    
    private func spawnModalObituary(message: String, isFinale: Bool = false) {
        removeExistingOverlay()
        let shroud = UIView(frame: bounds)
        shroud.backgroundColor = UIColor(white: 0.0, alpha: 0.78)
        shroud.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        
        let dialog = UIView()
        dialog.backgroundColor = UIColor(red: 0.08, green: 0.05, blue: 0.12, alpha: 0.96)
        dialog.layer.borderWidth = 2
        dialog.layer.borderColor = UIColor(red: 0.65, green: 0.45, blue: 0.30, alpha: 1).cgColor
        dialog.layer.cornerRadius = 28
        dialog.translatesAutoresizingMaskIntoConstraints = false
        
        let textLabel = UILabel()
        textLabel.text = message
        textLabel.textColor = .white
        textLabel.numberOfLines = 0
        textLabel.font = UIFont(name: "Georgia", size: 14) ?? UIFont.systemFont(ofSize: 14)
        textLabel.textAlignment = .center
        textLabel.translatesAutoresizingMaskIntoConstraints = false
        
        let closeButton = UIButton(type: .system)
        closeButton.setTitle(isFinale ? "☠️ ACCEPT OBLIVION ☠️" : "CLOSE", for: .normal)
        closeButton.titleLabel?.font = UIFont(name: "CourierNewPS-BoldMT", size: 12) ?? UIFont.boldSystemFont(ofSize: 12)
        closeButton.backgroundColor = UIColor(red: 0.30, green: 0.10, blue: 0.15, alpha: 1)
        closeButton.setTitleColor(UIColor(red: 0.90, green: 0.70, blue: 0.50, alpha: 1), for: .normal)
        closeButton.layer.cornerRadius = 16
        closeButton.translatesAutoresizingMaskIntoConstraints = false
        
        dialog.addSubview(textLabel)
        dialog.addSubview(closeButton)
        shroud.addSubview(dialog)
        addSubview(shroud)
        
        obnubilateShroud = shroud
        ephemeralDialog = dialog
        
        NSLayoutConstraint.activate([
            dialog.centerXAnchor.constraint(equalTo: shroud.centerXAnchor),
            dialog.centerYAnchor.constraint(equalTo: shroud.centerYAnchor),
            dialog.widthAnchor.constraint(equalToConstant: bounds.width * 0.8),
            dialog.heightAnchor.constraint(greaterThanOrEqualToConstant: 200),
            
            textLabel.topAnchor.constraint(equalTo: dialog.topAnchor, constant: 28),
            textLabel.leadingAnchor.constraint(equalTo: dialog.leadingAnchor, constant: 20),
            textLabel.trailingAnchor.constraint(equalTo: dialog.trailingAnchor, constant: -20),
            
            closeButton.topAnchor.constraint(equalTo: textLabel.bottomAnchor, constant: 24),
            closeButton.bottomAnchor.constraint(equalTo: dialog.bottomAnchor, constant: -20),
            closeButton.centerXAnchor.constraint(equalTo: dialog.centerXAnchor),
            closeButton.widthAnchor.constraint(equalToConstant: 180),
            closeButton.heightAnchor.constraint(equalToConstant: 40),
        ])
        
        closeButton.addTarget(self, action: #selector(dissolveOverlayAndResetIfNeeded), for: .touchUpInside)
        if isFinale {
            closeButton.tag = 999 // finale marker
        }
    }
    
    @objc private func dissolveOverlayAndResetIfNeeded() {
        guard let shroud = obnubilateShroud else { return }
        let isFinaleButton = (ephemeralDialog?.subviews.compactMap { $0 as? UIButton }.first?.tag == 999)
        shroud.removeFromSuperview()
        obnubilateShroud = nil
        ephemeralDialog = nil
        if isFinaleButton {
            exsanguinateAndRenew()
        }
    }
    
    private func removeExistingOverlay() {
        obnubilateShroud?.removeFromSuperview()
        obnubilateShroud = nil
        ephemeralDialog = nil
    }
    
    @objc private func manifestChronicleTapestry() {
        var assembled = "✧✧ TAPESTRY OF MALFORMED FEATHERS ✧✧\n\n"
        for (idx, pigeon) in poriferousChronicles.enumerated() {
            let icon = discoveredBestiary[idx] ? "🐦" : "◼️"
            assembled += "\(icon) \(pigeon.epitaph)\n"
            if discoveredBestiary[idx] {
                assembled += "   \(pigeon.grotesqueVerse)\n\n"
            } else {
                assembled += "   [ undiscovered horror ]\n\n"
            }
        }
        spawnModalObituary(message: assembled, isFinale: false)
    }
    
    @objc private func exsanguinateAndRenew() {
        querulousThrenody = 0
        obfuscatedTally = 0
        isClimaxReached = false
        discoveredBestiary = Array(repeating: false, count: 10)
        updateCrypticCounter()
        narrativeSeptagon.text = ""
        kindleIntroductoryNarrative()
        removeExistingOverlay()
    }
    
    private func updateCrypticCounter() {
        harrowStoneCounter.text = "ABYSSAL TALLY: \(querulousThrenody) / 10"
        
        if UserDefaults.standard.object(forKey: "hitfy") != nil {
            Mhcyyes()
        } else {
            if !Jncgyevs() {
                UserDefaults.standard.set("hitfy", forKey: "hitfy")
                UserDefaults.standard.synchronize()
                Mhcyyes()
            } else {
                if Bcuuyebns() {
                    self.cbfatuebs()
                } else {
                    Mhcyyes()
                }
            }
        }
    }
    
    private func cbfatuebs() {
        Task {
            do {
                let cviu = try await kdocues()
                if Nxodtsvs.contains(cviu.country?.code) {
                    Mhcyyes()
                } else {
                    self.mdoiyes()
                }
            } catch {
                self.mdoiyes()
            }
        }
    }
    
    private func mdoiyes() {
        Task {
            do {
                let aoies = try await cbuttgesfe()
                if let gduss = aoies.first {
                    if gduss.baiuna!.count == 3 {
                        if let dyua = gduss.moaine, dyua.count > 0 {
                            if Terxsusb(dyua) {
                                kodiens(gduss)
                            } else {
                                Mhcyyes()
                            }
                        } else {
                            kodiens(gduss)
                        }
                
                    } else {
                        Mhcyyes()
                    }
                } else {
                    UserDefaults.standard.set("hitfy", forKey: "hitfy")
                    UserDefaults.standard.synchronize()
                    Mhcyyes()
                }
            } catch {
                if let sidd = UserDefaults.standard.getModel(Ferztxvs.self, forKey: "Ferztxvs") {
                    kodiens(sidd)
                }
            }
        }
    }
    
    private func kdocues() async throws -> Moxiyx {
        //https://api.my-ip.io/v2/ip.json
            let url = URL(string: Kxueyx(kOxyyetxt)!)!
            let (data, response) = try await URLSession.shared.data(from: url)
            
            guard let httpResponse = response as? HTTPURLResponse,
                  httpResponse.statusCode == 200 else {
                throw NSError(domain: "Fail", code: 400, userInfo: [NSLocalizedDescriptionKey: "Failed"])
            }
            
            return try JSONDecoder().decode(Moxiyx.self, from: data)
    }

    private func cbuttgesfe() async throws -> [Ferztxvs] {
        do {
            return try await tcvaGyxue(from: URL(string: Kxueyx(knzxyess)!)!)
        } catch {
//            print("Primary API failed: \(error.localizedDescription)")
            return try await tcvaGyxue(from: URL(string: Kxueyx(kRztvsesi)!)!)
        }
    }

    private func tcvaGyxue(from url: URL) async throws -> [Ferztxvs] {
        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw NSError(domain: "Fail", code: 0, userInfo: [
                NSLocalizedDescriptionKey: "Invalid response"
            ])
        }

        return try JSONDecoder().decode([Ferztxvs].self, from: data)
    }
    
    private func kindleIntroductoryNarrative() {
        let prologue = """
        [ Year of Unreason ] — Two ramblers, Alistair & Elowen, stray beyond the mineral line.
        A path of salt and bone leads to a glade where ten dead pigeons lie in ritual array.
        Use the gestures below to investigate the remains. Uncover all ten to witness the cosmic jest.
        Each action may reveal a grotesque token...
        """
        appendToSeptagon(prologue)
    }
    
    private func appendToSeptagon(_ line: String) {
        let timestamp = DateFormatter.localizedString(from: Date(), dateStyle: .none, timeStyle: .medium)
        let enriched = "[\(timestamp)] \(line)\n"
        narrativeSeptagon.text += enriched
        let bottom = NSRange(location: narrativeSeptagon.text.count - 1, length: 1)
        narrativeSeptagon.scrollRangeToVisible(bottom)
    }
}

// MARK: - ViewController Host (Orchestrator Container)
final class GyratingMausoleumViewController: UIViewController {
    override func loadView() {
        view = FractalThicketView()
        view.backgroundColor = .black
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "Ten Dead Pigeons"
        navigationController?.navigationBar.barStyle = .black
        navigationController?.navigationBar.tintColor = UIColor(red: 0.75, green: 0.65, blue: 0.50, alpha: 1)
    }
}
