import Foundation
import Combine
import SwiftUI
// ======================================================
// MARK: - 1️⃣ Chaos Rule Entry (Rule Designer)
// ======================================================
struct ChaosRuleEntry: Identifiable, Codable {
    var id = UUID()

    var ruleName: String
    var ruleCategory: String
    var shortDescription: String
    var detailedExplanation: String

    // Image (picked from gallery) - e.g. rule sketch / icon
    var ruleImageData: Data?

    var ballCount: Int
    var goalSizeModifier: Double
    var timeFreezeEnabled: Bool
    var reversePlayEnabled: Bool
    var randomKickDirection: Bool

    var scoringMultiplier: Double
    var foulEffectLevel: Int              // 0–100
    var staminaDrainMultiplier: Double

    var fairnessRating: Int               // 0–100
    var chaosIntensityLevel: Int          // 0–100
    var notes: String
}


// ======================================================
// MARK: - 2️⃣ Team Adaptability Entry
// ======================================================
struct ChaosTeamAdaptabilityEntry: Identifiable, Codable {
    var id = UUID()

    var teamName: String
    var managerName: String
    var formationStyle: String
    var experienceLevel: Int              // 0–100

    // Image (picked from gallery) - team logo / badge
    var teamLogoData: Data?

    var adaptabilityScore: Int            // 0–100
    var tacticalFlexibility: Int          // 0–100
    var mentalResilience: Int             // 0–100
    var disciplineControl: Int            // 0–100
    var improvisationAbility: Int         // 0–100

    var reactionToRuleChanges: String
    var preferredChaosLevel: Int          // 0–100
    var weaknessUnderChaos: String
    var strengthUnderChaos: String

    var notes: String
}


// ======================================================
// MARK: - 3️⃣ Chaos Mode Entry (Mode Creator)
// ======================================================
struct ChaosModeEntry: Identifiable, Codable {
    var id = UUID()

    var modeName: String
    var themeName: String
    var description: String

    // Image (picked from gallery) - mode poster
    var modePosterData: Data?

    var maxTeamsAllowed: Int
    var matchDurationMinutes: Int
    var halvesCount: Int

    var ruleComplexityLevel: Int          // 0–100
    var chaosDensityLevel: Int            // 0–100
    var skillVsChaosBalance: Int          // 0–100

    var allowedSubstitutions: Int
    var penaltyRulesModified: Bool
    var overtimeEnabled: Bool

    var difficultyRating: Int             // 0–100
    var recommendedExperience: String
    var notes: String
}


// ======================================================
// MARK: - 4️⃣ Chaos Match Record (VS Chaos Match)
// ======================================================
struct ChaosMatchEntry: Identifiable, Codable {
    var id = UUID()

    var matchTitle: String
    var matchDate: String                 // YYYY-MM-DD
    var locationStyle: String

    // Image (picked from gallery) - match poster / custom banner
    var matchBannerData: Data?

    var teamAName: String
    var teamBName: String

    var chaosRulesSummary: String
    var modeNameUsed: String

    var teamAAdaptabilityScore: Int
    var teamBAdaptabilityScore: Int

    var finalScoreTeamA: Int
    var finalScoreTeamB: Int

    var dominantChaosFactor: String
    var matchStabilityRating: Int         // 0–100
    var unpredictabilityLevel: Int        // 0–100

    var entertainmentRating: Int          // 0–100
    var learningTakeaway: String
    var notes: String
}


// ======================================================
// MARK: - 1️⃣ Chaos Rule Manager
// ======================================================
class ChaosRuleManager: ObservableObject {
    @Published var entries: [ChaosRuleEntry] = [] {
        didSet { save() }
    }
    private let key = "ChaosRuleEntries"

    init() {
        load()
        if entries.isEmpty {
            entries = [
                ChaosRuleEntry(
                    ruleName: "Double Ball Madness",
                    ruleCategory: "Physics",
                    shortDescription: "Two balls active at the same time.",
                    detailedExplanation: "Match runs with 2 balls simultaneously. Teams must track both balls and defend multiple threats.",
                    ruleImageData: nil,
                    ballCount: 2,
                    goalSizeModifier: 1.0,
                    timeFreezeEnabled: false,
                    reversePlayEnabled: false,
                    randomKickDirection: false,
                    scoringMultiplier: 1.0,
                    foulEffectLevel: 45,
                    staminaDrainMultiplier: 1.15,
                    fairnessRating: 60,
                    chaosIntensityLevel: 80,
                    notes: "Great for creating high pressure and multi-attack scenarios."
                ),
                ChaosRuleEntry(
                    ruleName: "Shrinking Goals",
                    ruleCategory: "Field",
                    shortDescription: "Goals shrink over time to increase difficulty.",
                    detailedExplanation: "Goal size reduces gradually each half. Early shots become more valuable, late shots require precision.",
                    ruleImageData: nil,
                    ballCount: 1,
                    goalSizeModifier: 0.75,
                    timeFreezeEnabled: false,
                    reversePlayEnabled: false,
                    randomKickDirection: false,
                    scoringMultiplier: 1.2,
                    foulEffectLevel: 40,
                    staminaDrainMultiplier: 1.05,
                    fairnessRating: 72,
                    chaosIntensityLevel: 65,
                    notes: "Encourages early aggression and smarter finishing."
                )
            ]
            save()
        }
    }

    func add(_ item: ChaosRuleEntry) { entries.append(item) }

    func update(_ item: ChaosRuleEntry) {
        if let i = entries.firstIndex(where: { $0.id == item.id }) { entries[i] = item }
    }

    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: key),
              let decoded = try? JSONDecoder().decode([ChaosRuleEntry].self, from: data)
        else { return }
        entries = decoded
    }

    private func save() {
        guard let encoded = try? JSONEncoder().encode(entries) else { return }
        UserDefaults.standard.set(encoded, forKey: key)
    }
}


// ======================================================
// MARK: - 2️⃣ Team Adaptability Manager
// ======================================================
class ChaosTeamAdaptabilityManager: ObservableObject {
    @Published var entries: [ChaosTeamAdaptabilityEntry] = [] {
        didSet { save() }
    }
    private let key = "ChaosTeamAdaptabilityEntries"

    init() {
        load()
        if entries.isEmpty {
            entries = [
                ChaosTeamAdaptabilityEntry(
                    teamName: "Storm Switchers",
                    managerName: "Coach Nova",
                    formationStyle: "Fluid",
                    experienceLevel: 78,
                    teamLogoData: nil,
                    adaptabilityScore: 86,
                    tacticalFlexibility: 90,
                    mentalResilience: 74,
                    disciplineControl: 62,
                    improvisationAbility: 92,
                    reactionToRuleChanges: "Calm",
                    preferredChaosLevel: 75,
                    weaknessUnderChaos: "Can over-rotate and lose shape",
                    strengthUnderChaos: "Fast adaptation and creative solutions",
                    notes: "Best for complex rules with frequent changes."
                ),
                ChaosTeamAdaptabilityEntry(
                    teamName: "Iron Pattern FC",
                    managerName: "Coach Malik",
                    formationStyle: "Fixed",
                    experienceLevel: 70,
                    teamLogoData: nil,
                    adaptabilityScore: 58,
                    tacticalFlexibility: 55,
                    mentalResilience: 88,
                    disciplineControl: 84,
                    improvisationAbility: 45,
                    reactionToRuleChanges: "Aggressive",
                    preferredChaosLevel: 35,
                    weaknessUnderChaos: "Struggles when rules break structure",
                    strengthUnderChaos: "Strong mental stability and discipline",
                    notes: "Performs well when chaos is limited and rules are strict."
                )
            ]
            save()
        }
    }

    func add(_ item: ChaosTeamAdaptabilityEntry) { entries.append(item) }

    func update(_ item: ChaosTeamAdaptabilityEntry) {
        if let i = entries.firstIndex(where: { $0.id == item.id }) { entries[i] = item }
    }

    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: key),
              let decoded = try? JSONDecoder().decode([ChaosTeamAdaptabilityEntry].self, from: data)
        else { return }
        entries = decoded
    }

    private func save() {
        guard let encoded = try? JSONEncoder().encode(entries) else { return }
        UserDefaults.standard.set(encoded, forKey: key)
    }
}


// ======================================================
// MARK: - 3️⃣ Chaos Mode Manager
// ======================================================
class ChaosModeManager: ObservableObject {
    @Published var entries: [ChaosModeEntry] = [] {
        didSet { save() }
    }
    private let key = "ChaosModeEntries"

    init() {
        load()
        if entries.isEmpty {
            entries = [
                ChaosModeEntry(
                    modeName: "Arcade Mayhem",
                    themeName: "Arcade",
                    description: "Fast, loud, high-action mode with stacked weird rules.",
                    modePosterData: nil,
                    maxTeamsAllowed: 2,
                    matchDurationMinutes: 60,
                    halvesCount: 2,
                    ruleComplexityLevel: 70,
                    chaosDensityLevel: 80,
                    skillVsChaosBalance: 45,
                    allowedSubstitutions: 6,
                    penaltyRulesModified: true,
                    overtimeEnabled: false,
                    difficultyRating: 65,
                    recommendedExperience: "Intermediate",
                    notes: "Good starter chaos mode for quick creative matches."
                ),
                ChaosModeEntry(
                    modeName: "Experiment Lab",
                    themeName: "Experimental",
                    description: "A controlled sandbox mode for testing one rule at a time.",
                    modePosterData: nil,
                    maxTeamsAllowed: 2,
                    matchDurationMinutes: 90,
                    halvesCount: 2,
                    ruleComplexityLevel: 45,
                    chaosDensityLevel: 35,
                    skillVsChaosBalance: 70,
                    allowedSubstitutions: 5,
                    penaltyRulesModified: false,
                    overtimeEnabled: true,
                    difficultyRating: 40,
                    recommendedExperience: "Beginner",
                    notes: "Best for documenting outcomes and learning how rules affect play."
                )
            ]
            save()
        }
    }

    func add(_ item: ChaosModeEntry) { entries.append(item) }

    func update(_ item: ChaosModeEntry) {
        if let i = entries.firstIndex(where: { $0.id == item.id }) { entries[i] = item }
    }

    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: key),
              let decoded = try? JSONDecoder().decode([ChaosModeEntry].self, from: data)
        else { return }
        entries = decoded
    }

    private func save() {
        guard let encoded = try? JSONEncoder().encode(entries) else { return }
        UserDefaults.standard.set(encoded, forKey: key)
    }
}


// ======================================================
// MARK: - 4️⃣ Chaos Match Manager
// ======================================================
class ChaosMatchManager: ObservableObject {
    @Published var entries: [ChaosMatchEntry] = [] {
        didSet { save() }
    }
    private let key = "ChaosMatchEntries"

    init() {
        load()
        if entries.isEmpty {
            entries = [
                ChaosMatchEntry(
                    matchTitle: "Storm Switchers vs Iron Pattern",
                    matchDate: "2026-01-20",
                    locationStyle: "Virtual Arena",
                    matchBannerData: nil,
                    teamAName: "Storm Switchers",
                    teamBName: "Iron Pattern FC",
                    chaosRulesSummary: "Two balls active + scoring multiplier 1.2",
                    modeNameUsed: "Arcade Mayhem",
                    teamAAdaptabilityScore: 86,
                    teamBAdaptabilityScore: 58,
                    finalScoreTeamA: 4,
                    finalScoreTeamB: 2,
                    dominantChaosFactor: "Double Ball Madness",
                    matchStabilityRating: 40,
                    unpredictabilityLevel: 85,
                    entertainmentRating: 92,
                    learningTakeaway: "High flexibility teams gain advantage when attention is split.",
                    notes: "Team A handled chaos better through fast shape shifting."
                ),
                ChaosMatchEntry(
                    matchTitle: "Iron Pattern vs Storm Switchers",
                    matchDate: "2026-01-18",
                    locationStyle: "Stadium",
                    matchBannerData: nil,
                    teamAName: "Iron Pattern FC",
                    teamBName: "Storm Switchers",
                    chaosRulesSummary: "Shrinking goals + strict fouls",
                    modeNameUsed: "Experiment Lab",
                    teamAAdaptabilityScore: 58,
                    teamBAdaptabilityScore: 86,
                    finalScoreTeamA: 1,
                    finalScoreTeamB: 1,
                    dominantChaosFactor: "Shrinking Goals",
                    matchStabilityRating: 70,
                    unpredictabilityLevel: 55,
                    entertainmentRating: 68,
                    learningTakeaway: "Goal size changes reduce finishing success for both sides.",
                    notes: "More structured match; chaos mainly impacted shot selection."
                )
            ]
            save()
        }
    }

    func add(_ item: ChaosMatchEntry) { entries.append(item) }

    func update(_ item: ChaosMatchEntry) {
        if let i = entries.firstIndex(where: { $0.id == item.id }) { entries[i] = item }
    }

    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: key),
              let decoded = try? JSONDecoder().decode([ChaosMatchEntry].self, from: data)
        else { return }
        entries = decoded
    }

    private func save() {
        guard let encoded = try? JSONEncoder().encode(entries) else { return }
        UserDefaults.standard.set(encoded, forKey: key)
    }
}
