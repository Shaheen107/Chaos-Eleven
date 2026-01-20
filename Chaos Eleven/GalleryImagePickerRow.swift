import SwiftUI
import PhotosUI

// ======================================================
// MARK: - Helpers
// ======================================================
private func intFrom(_ s: String) -> Int { Int(s) ?? 0 }
private func doubleFrom(_ s: String) -> Double { Double(s) ?? 0 }

// ======================================================
// MARK: - Enhanced Gallery Image Picker
// ======================================================
private struct ChaosGalleryImagePickerRow: View {
    let title: String
    @Binding var imageData: Data?
    @State private var pickedItem: PhotosPickerItem?

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.system(size: 13, weight: .bold))
                .foregroundColor(.chaosOrange)
                .textCase(.uppercase)
                .tracking(0.5)

            HStack(spacing: 16) {
                // Image Preview
                ZStack {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.chaosCharcoal)
                        .frame(width: 90, height: 90)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.chaosOrange.opacity(0.3), lineWidth: 2)
                        )

                    if let imageData, let ui = UIImage(data: imageData) {
                        Image(uiImage: ui)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 90, height: 90)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                    } else {
                        Image(systemName: "photo.badge.plus")
                            .font(.system(size: 32, weight: .semibold))
                            .foregroundColor(.chaosOrange.opacity(0.5))
                    }
                }

                // Action Buttons
                VStack(alignment: .leading, spacing: 10) {
                    PhotosPicker(selection: $pickedItem, matching: .images) {
                        HStack(spacing: 8) {
                            Image(systemName: "photo.on.rectangle")
                                .font(.system(size: 14, weight: .semibold))
                            Text("Select Image")
                                .font(.system(size: 14, weight: .semibold))
                        }
                        .foregroundColor(.chaosOrange)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(Color.chaosOrange.opacity(0.15))
                        .cornerRadius(10)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.chaosOrange.opacity(0.3), lineWidth: 1)
                        )
                    }

                    Button(role: .destructive) {
                        imageData = nil
                        pickedItem = nil
                    } label: {
                        HStack(spacing: 8) {
                            Image(systemName: "trash")
                                .font(.system(size: 14, weight: .semibold))
                            Text("Remove")
                                .font(.system(size: 14, weight: .semibold))
                        }
                        .foregroundColor(imageData == nil ? .chaosGrayText : .chaosRed)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(Color.chaosCharcoal)
                        .cornerRadius(10)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(imageData == nil ? Color.chaosGrayText.opacity(0.2) : Color.chaosRed.opacity(0.3), lineWidth: 1)
                        )
                    }
                    .disabled(imageData == nil)
                }

                Spacer()
            }
        }
        .onChange(of: pickedItem) { newItem in
            guard let newItem else { return }
            Task {
                if let data = try? await newItem.loadTransferable(type: Data.self) {
                    await MainActor.run { imageData = data }
                }
            }
        }
        .padding(.vertical, 8)
    }
}

// ======================================================
// MARK: - Helper Components
// ======================================================

private struct SectionHeader: View {
    let icon: String
    let title: String
    
    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 12, weight: .bold))
            Text(title)
                .font(.system(size: 13, weight: .bold))
                .textCase(.uppercase)
                .tracking(0.5)
        }
        .foregroundColor(.chaosOrange)
    }
}

private struct ChaosToggleRow: View {
    let title: String
    let icon: String
    @Binding var isOn: Bool
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(isOn ? .chaosOrange : .chaosGrayText)
                .frame(width: 24)
            
            Text(title)
                .font(.system(size: 16, weight: .medium))
            
            Spacer()
            
            Toggle("", isOn: $isOn)
                .tint(.chaosOrange)
        }
    }
}

// ======================================================
// MARK: - 1️⃣ Add/Edit Chaos Rule (Enhanced)
// ======================================================
struct AddEditChaosRuleView: View {
    @EnvironmentObject var manager: ChaosRuleManager
    @Environment(\.dismiss) var dismiss
    let entryToEdit: ChaosRuleEntry?
    
    @State private var ruleName = ""
    @State private var ruleCategory = ""
    @State private var shortDescription = ""
    @State private var detailedExplanation = ""
    @State private var ruleImageData: Data? = nil
    @State private var ballCount = ""
    @State private var goalSizeModifier = ""
    @State private var timeFreezeEnabled = false
    @State private var reversePlayEnabled = false
    @State private var randomKickDirection = false
    @State private var scoringMultiplier = ""
    @State private var foulEffectLevel = ""
    @State private var staminaDrainMultiplier = ""
    @State private var fairnessRating = ""
    @State private var chaosIntensityLevel = ""
    @State private var notes = ""

    var body: some View {
        NavigationView {
            ZStack {
                Color.chaosBlack.ignoresSafeArea()
                
                Form {
                    Section {
                        TextField("Rule Name", text: $ruleName)
                        TextField("Category (Physics/Time/Field)", text: $ruleCategory)
                        TextField("Short Description", text: $shortDescription)
                        TextField("Detailed Explanation", text: $detailedExplanation)
                    } header: {
                        SectionHeader(icon: "wand.and.stars", title: "Rule Info")
                    }

                    Section {
                        ChaosGalleryImagePickerRow(title: "Rule Image", imageData: $ruleImageData)
                    } header: {
                        SectionHeader(icon: "photo", title: "Visual")
                    }

                    Section {
                        TextField("Ball Count", text: $ballCount).keyboardType(.numberPad)
                        TextField("Goal Size (0.75 / 1.0 / 1.25)", text: $goalSizeModifier).keyboardType(.decimalPad)
                        ChaosToggleRow(title: "Time Freeze", icon: "snowflake", isOn: $timeFreezeEnabled)
                        ChaosToggleRow(title: "Reverse Play", icon: "arrow.uturn.backward", isOn: $reversePlayEnabled)
                        ChaosToggleRow(title: "Random Kicks", icon: "arrow.triangle.swap", isOn: $randomKickDirection)
                    } header: {
                        SectionHeader(icon: "slider.horizontal.3", title: "Core Settings")
                    }

                    Section {
                        TextField("Scoring Multiplier", text: $scoringMultiplier).keyboardType(.decimalPad)
                        TextField("Foul Effect (0-100)", text: $foulEffectLevel).keyboardType(.numberPad)
                        TextField("Stamina Drain", text: $staminaDrainMultiplier).keyboardType(.decimalPad)
                    } header: {
                        SectionHeader(icon: "bolt.fill", title: "Impact")
                    }

                    Section {
                        TextField("Fairness (0-100)", text: $fairnessRating).keyboardType(.numberPad)
                        TextField("Chaos Intensity (0-100)", text: $chaosIntensityLevel).keyboardType(.numberPad)
                        TextField("Notes", text: $notes, axis: .vertical).lineLimit(3...6)
                    } header: {
                        SectionHeader(icon: "star.fill", title: "Ratings")
                    }
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle(entryToEdit == nil ? "Add Rule" : "Edit Rule")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Color.chaosBlack, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }.foregroundColor(.chaosGrayText)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { save() }.foregroundColor(.chaosOrange).fontWeight(.bold)
                }
            }
            .onAppear(perform: populate)
        }
        .preferredColorScheme(.dark)
    }

    private func populate() {
        guard let e = entryToEdit else { return }
        ruleName = e.ruleName; ruleCategory = e.ruleCategory
        shortDescription = e.shortDescription; detailedExplanation = e.detailedExplanation
        ruleImageData = e.ruleImageData; ballCount = String(e.ballCount)
        goalSizeModifier = String(e.goalSizeModifier)
        timeFreezeEnabled = e.timeFreezeEnabled; reversePlayEnabled = e.reversePlayEnabled
        randomKickDirection = e.randomKickDirection; scoringMultiplier = String(e.scoringMultiplier)
        foulEffectLevel = String(e.foulEffectLevel); staminaDrainMultiplier = String(e.staminaDrainMultiplier)
        fairnessRating = String(e.fairnessRating); chaosIntensityLevel = String(e.chaosIntensityLevel)
        notes = e.notes
    }

    private func save() {
        var newEntry = ChaosRuleEntry(
            ruleName: ruleName, ruleCategory: ruleCategory, shortDescription: shortDescription,
            detailedExplanation: detailedExplanation, ruleImageData: ruleImageData,
            ballCount: intFrom(ballCount), goalSizeModifier: doubleFrom(goalSizeModifier),
            timeFreezeEnabled: timeFreezeEnabled, reversePlayEnabled: reversePlayEnabled,
            randomKickDirection: randomKickDirection, scoringMultiplier: doubleFrom(scoringMultiplier),
            foulEffectLevel: intFrom(foulEffectLevel), staminaDrainMultiplier: doubleFrom(staminaDrainMultiplier),
            fairnessRating: intFrom(fairnessRating), chaosIntensityLevel: intFrom(chaosIntensityLevel),
            notes: notes
        )
        if let existing = entryToEdit {
            newEntry.id = existing.id
            manager.update(newEntry)
        } else {
            manager.add(newEntry)
        }
        dismiss()
    }
}

// ======================================================
// MARK: - 2️⃣ Add/Edit Team Adaptability (Enhanced)
// ======================================================
struct AddEditChaosTeamAdaptabilityView: View {
    @EnvironmentObject var manager: ChaosTeamAdaptabilityManager
    @Environment(\.dismiss) var dismiss
    let entryToEdit: ChaosTeamAdaptabilityEntry?

    @State private var teamName = ""
    @State private var managerName = ""
    @State private var formationStyle = ""
    @State private var experienceLevel = ""
    @State private var teamLogoData: Data? = nil
    @State private var adaptabilityScore = ""
    @State private var tacticalFlexibility = ""
    @State private var mentalResilience = ""
    @State private var disciplineControl = ""
    @State private var improvisationAbility = ""
    @State private var reactionToRuleChanges = ""
    @State private var preferredChaosLevel = ""
    @State private var weaknessUnderChaos = ""
    @State private var strengthUnderChaos = ""
    @State private var notes = ""

    var body: some View {
        NavigationView {
            ZStack {
                Color.chaosBlack.ignoresSafeArea()
                
                Form {
                    Section {
                        TextField("Team Name", text: $teamName)
                        TextField("Manager Name", text: $managerName)
                        TextField("Formation (Fixed/Fluid)", text: $formationStyle)
                        TextField("Experience (0-100)", text: $experienceLevel).keyboardType(.numberPad)
                    } header: {
                        SectionHeader(icon: "shield.lefthalf.filled", title: "Team Info")
                    }

                    Section {
                        ChaosGalleryImagePickerRow(title: "Team Logo", imageData: $teamLogoData)
                    } header: {
                        SectionHeader(icon: "photo", title: "Visual")
                    }

                    Section {
                        TextField("Adaptability", text: $adaptabilityScore).keyboardType(.numberPad)
                        TextField("Tactical Flexibility", text: $tacticalFlexibility).keyboardType(.numberPad)
                        TextField("Mental Resilience", text: $mentalResilience).keyboardType(.numberPad)
                        TextField("Discipline Control", text: $disciplineControl).keyboardType(.numberPad)
                        TextField("Improvisation", text: $improvisationAbility).keyboardType(.numberPad)
                    } header: {
                        SectionHeader(icon: "chart.bar.fill", title: "Ratings (0-100)")
                    }

                    Section {
                        TextField("Reaction Style", text: $reactionToRuleChanges)
                        TextField("Preferred Chaos", text: $preferredChaosLevel).keyboardType(.numberPad)
                        TextField("Weakness", text: $weaknessUnderChaos)
                        TextField("Strength", text: $strengthUnderChaos)
                        TextField("Notes", text: $notes, axis: .vertical).lineLimit(3...6)
                    } header: {
                        SectionHeader(icon: "sparkles", title: "Chaos Behavior")
                    }
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle(entryToEdit == nil ? "Add Team" : "Edit Team")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Color.chaosBlack, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }.foregroundColor(.chaosGrayText)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { save() }.foregroundColor(.chaosOrange).fontWeight(.bold)
                }
            }
            .onAppear(perform: populate)
        }
        .preferredColorScheme(.dark)
    }

    private func populate() {
        guard let e = entryToEdit else { return }
        teamName = e.teamName; managerName = e.managerName; formationStyle = e.formationStyle
        experienceLevel = String(e.experienceLevel); teamLogoData = e.teamLogoData
        adaptabilityScore = String(e.adaptabilityScore); tacticalFlexibility = String(e.tacticalFlexibility)
        mentalResilience = String(e.mentalResilience); disciplineControl = String(e.disciplineControl)
        improvisationAbility = String(e.improvisationAbility); reactionToRuleChanges = e.reactionToRuleChanges
        preferredChaosLevel = String(e.preferredChaosLevel); weaknessUnderChaos = e.weaknessUnderChaos
        strengthUnderChaos = e.strengthUnderChaos; notes = e.notes
    }

    private func save() {
        var newEntry = ChaosTeamAdaptabilityEntry(
            teamName: teamName, managerName: managerName, formationStyle: formationStyle,
            experienceLevel: intFrom(experienceLevel), teamLogoData: teamLogoData,
            adaptabilityScore: intFrom(adaptabilityScore), tacticalFlexibility: intFrom(tacticalFlexibility),
            mentalResilience: intFrom(mentalResilience), disciplineControl: intFrom(disciplineControl),
            improvisationAbility: intFrom(improvisationAbility), reactionToRuleChanges: reactionToRuleChanges,
            preferredChaosLevel: intFrom(preferredChaosLevel), weaknessUnderChaos: weaknessUnderChaos,
            strengthUnderChaos: strengthUnderChaos, notes: notes
        )
        if let existing = entryToEdit {
            newEntry.id = existing.id
            manager.update(newEntry)
        } else {
            manager.add(newEntry)
        }
        dismiss()
    }
}

// ======================================================
// MARK: - 3️⃣ Add/Edit Chaos Mode (Enhanced)
// ======================================================
struct AddEditChaosModeView: View {
    @EnvironmentObject var manager: ChaosModeManager
    @Environment(\.dismiss) var dismiss
    let entryToEdit: ChaosModeEntry?

    @State private var modeName = ""
    @State private var themeName = ""
    @State private var description = ""
    @State private var modePosterData: Data? = nil
    @State private var maxTeamsAllowed = ""
    @State private var matchDurationMinutes = ""
    @State private var halvesCount = ""
    @State private var ruleComplexityLevel = ""
    @State private var chaosDensityLevel = ""
    @State private var skillVsChaosBalance = ""
    @State private var allowedSubstitutions = ""
    @State private var penaltyRulesModified = false
    @State private var overtimeEnabled = false
    @State private var difficultyRating = ""
    @State private var recommendedExperience = ""
    @State private var notes = ""

    var body: some View {
        NavigationView {
            ZStack {
                Color.chaosBlack.ignoresSafeArea()
                
                Form {
                    Section {
                        TextField("Mode Name", text: $modeName)
                        TextField("Theme Name", text: $themeName)
                        TextField("Description", text: $description, axis: .vertical).lineLimit(2...4)
                    } header: {
                        SectionHeader(icon: "sparkles.rectangle.stack", title: "Mode Info")
                    }

                    Section {
                        ChaosGalleryImagePickerRow(title: "Mode Poster", imageData: $modePosterData)
                    } header: {
                        SectionHeader(icon: "photo", title: "Visual")
                    }

                    Section {
                        TextField("Max Teams", text: $maxTeamsAllowed).keyboardType(.numberPad)
                        TextField("Duration (Minutes)", text: $matchDurationMinutes).keyboardType(.numberPad)
                        TextField("Halves Count", text: $halvesCount).keyboardType(.numberPad)
                    } header: {
                        SectionHeader(icon: "timer", title: "Match Setup")
                    }

                    Section {
                        TextField("Rule Complexity", text: $ruleComplexityLevel).keyboardType(.numberPad)
                        TextField("Chaos Density", text: $chaosDensityLevel).keyboardType(.numberPad)
                        TextField("Skill vs Chaos", text: $skillVsChaosBalance).keyboardType(.numberPad)
                    } header: {
                        SectionHeader(icon: "gauge.high", title: "Balance (0-100)")
                    }

                    Section {
                        TextField("Substitutions", text: $allowedSubstitutions).keyboardType(.numberPad)
                        ChaosToggleRow(title: "Penalty Modified", icon: "target", isOn: $penaltyRulesModified)
                        ChaosToggleRow(title: "Overtime", icon: "clock.badge.checkmark", isOn: $overtimeEnabled)
                    } header: {
                        SectionHeader(icon: "slider.horizontal.3", title: "Rules")
                    }

                    Section {
                        TextField("Difficulty (0-100)", text: $difficultyRating).keyboardType(.numberPad)
                        TextField("Recommended For", text: $recommendedExperience)
                        TextField("Notes", text: $notes, axis: .vertical).lineLimit(3...6)
                    } header: {
                        SectionHeader(icon: "star.circle.fill", title: "Extra")
                    }
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle(entryToEdit == nil ? "Add Mode" : "Edit Mode")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Color.chaosBlack, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }.foregroundColor(.chaosGrayText)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { save() }.foregroundColor(.chaosOrange).fontWeight(.bold)
                }
            }
            .onAppear(perform: populate)
        }
        .preferredColorScheme(.dark)
    }

    private func populate() {
        guard let e = entryToEdit else { return }
        modeName = e.modeName; themeName = e.themeName; description = e.description
        modePosterData = e.modePosterData; maxTeamsAllowed = String(e.maxTeamsAllowed)
        matchDurationMinutes = String(e.matchDurationMinutes); halvesCount = String(e.halvesCount)
        ruleComplexityLevel = String(e.ruleComplexityLevel); chaosDensityLevel = String(e.chaosDensityLevel)
        skillVsChaosBalance = String(e.skillVsChaosBalance); allowedSubstitutions = String(e.allowedSubstitutions)
        penaltyRulesModified = e.penaltyRulesModified; overtimeEnabled = e.overtimeEnabled
        difficultyRating = String(e.difficultyRating); recommendedExperience = e.recommendedExperience
        notes = e.notes
    }

    private func save() {
        var newEntry = ChaosModeEntry(
            modeName: modeName, themeName: themeName, description: description, modePosterData: modePosterData,
            maxTeamsAllowed: intFrom(maxTeamsAllowed), matchDurationMinutes: intFrom(matchDurationMinutes),
            halvesCount: intFrom(halvesCount), ruleComplexityLevel: intFrom(ruleComplexityLevel),
            chaosDensityLevel: intFrom(chaosDensityLevel), skillVsChaosBalance: intFrom(skillVsChaosBalance),
            allowedSubstitutions: intFrom(allowedSubstitutions), penaltyRulesModified: penaltyRulesModified,
            overtimeEnabled: overtimeEnabled, difficultyRating: intFrom(difficultyRating),
            recommendedExperience: recommendedExperience, notes: notes
        )
        if let existing = entryToEdit {
            newEntry.id = existing.id
            manager.update(newEntry)
        } else {
            manager.add(newEntry)
        }
        dismiss()
    }
}

// ======================================================
// MARK: - 4️⃣ Add/Edit Chaos Match (Enhanced)
// ======================================================
struct AddEditChaosMatchView: View {
    @EnvironmentObject var manager: ChaosMatchManager
    @Environment(\.dismiss) var dismiss
    let entryToEdit: ChaosMatchEntry?

    @State private var matchTitle = ""
    @State private var matchDate = ""
    @State private var locationStyle = ""
    @State private var matchBannerData: Data? = nil
    @State private var teamAName = ""
    @State private var teamBName = ""
    @State private var chaosRulesSummary = ""
    @State private var modeNameUsed = ""
    @State private var teamAAdaptabilityScore = ""
    @State private var teamBAdaptabilityScore = ""
    @State private var finalScoreTeamA = ""
    @State private var finalScoreTeamB = ""
    @State private var dominantChaosFactor = ""
    @State private var matchStabilityRating = ""
    @State private var unpredictabilityLevel = ""
    @State private var entertainmentRating = ""
    @State private var learningTakeaway = ""
    @State private var notes = ""

    var body: some View {
        NavigationView {
            ZStack {
                Color.chaosBlack.ignoresSafeArea()
                
                Form {
                    Section {
                        TextField("Match Title", text: $matchTitle)
                        TextField("Date (YYYY-MM-DD)", text: $matchDate)
                        TextField("Location", text: $locationStyle)
                    } header: {
                        SectionHeader(icon: "bolt.horizontal.fill", title: "Match Info")
                    }

                    Section {
                        ChaosGalleryImagePickerRow(title: "Match Banner", imageData: $matchBannerData)
                    } header: {
                        SectionHeader(icon: "photo", title: "Visual")
                    }

                    Section {
                        TextField("Team A Name", text: $teamAName)
                        TextField("Team B Name", text: $teamBName)
                    } header: {
                        SectionHeader(icon: "shield.fill", title: "Teams")
                    }

                    Section {
                        TextField("Chaos Rules Applied", text: $chaosRulesSummary)
                        TextField("Mode Used", text: $modeNameUsed)
                    } header: {
                        SectionHeader(icon: "doc.text.fill", title: "Rules")
                    }

                    Section {
                        TextField("Team A Adaptability", text: $teamAAdaptabilityScore).keyboardType(.numberPad)
                        TextField("Team B Adaptability", text: $teamBAdaptabilityScore).keyboardType(.numberPad)
                        TextField("Score Team A", text: $finalScoreTeamA).keyboardType(.numberPad)
                        TextField("Score Team B", text: $finalScoreTeamB).keyboardType(.numberPad)
                    } header: {
                        SectionHeader(icon: "sportscourt.fill", title: "Scores")
                    }

                    Section {
                        TextField("Dominant Factor", text: $dominantChaosFactor)
                        TextField("Stability (0-100)", text: $matchStabilityRating).keyboardType(.numberPad)
                        TextField("Unpredictability", text: $unpredictabilityLevel).keyboardType(.numberPad)
                        TextField("Entertainment", text: $entertainmentRating).keyboardType(.numberPad)
                    } header: {
                        SectionHeader(icon: "chart.bar.fill", title: "Ratings")
                    }

                    Section {
                        TextField("Learning", text: $learningTakeaway, axis: .vertical).lineLimit(2...4)
                        TextField("Notes", text: $notes, axis: .vertical).lineLimit(3...6)
                    } header: {
                        SectionHeader(icon: "lightbulb.fill", title: "Summary")
                    }
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle(entryToEdit == nil ? "Add Match" : "Edit Match")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Color.chaosBlack, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }.foregroundColor(.chaosGrayText)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { save() }.foregroundColor(.chaosOrange).fontWeight(.bold)
                }
            }
            .onAppear(perform: populate)
        }
        .preferredColorScheme(.dark)
    }

    private func populate() {
        guard let e = entryToEdit else { return }
        matchTitle = e.matchTitle; matchDate = e.matchDate; locationStyle = e.locationStyle
        matchBannerData = e.matchBannerData; teamAName = e.teamAName; teamBName = e.teamBName
        chaosRulesSummary = e.chaosRulesSummary; modeNameUsed = e.modeNameUsed
        teamAAdaptabilityScore = String(e.teamAAdaptabilityScore); teamBAdaptabilityScore = String(e.teamBAdaptabilityScore)
        finalScoreTeamA = String(e.finalScoreTeamA); finalScoreTeamB = String(e.finalScoreTeamB)
        dominantChaosFactor = e.dominantChaosFactor; matchStabilityRating = String(e.matchStabilityRating)
        unpredictabilityLevel = String(e.unpredictabilityLevel); entertainmentRating = String(e.entertainmentRating)
        learningTakeaway = e.learningTakeaway; notes = e.notes
    }

    private func save() {
        var newEntry = ChaosMatchEntry(
            matchTitle: matchTitle, matchDate: matchDate, locationStyle: locationStyle,
            matchBannerData: matchBannerData, teamAName: teamAName, teamBName: teamBName,
            chaosRulesSummary: chaosRulesSummary, modeNameUsed: modeNameUsed,
            teamAAdaptabilityScore: intFrom(teamAAdaptabilityScore),
            teamBAdaptabilityScore: intFrom(teamBAdaptabilityScore),
            finalScoreTeamA: intFrom(finalScoreTeamA), finalScoreTeamB: intFrom(finalScoreTeamB),
            dominantChaosFactor: dominantChaosFactor, matchStabilityRating: intFrom(matchStabilityRating),
            unpredictabilityLevel: intFrom(unpredictabilityLevel), entertainmentRating: intFrom(entertainmentRating),
            learningTakeaway: learningTakeaway, notes: notes
        )
        if let existing = entryToEdit {
            newEntry.id = existing.id
            manager.update(newEntry)
        } else {
            manager.add(newEntry)
        }
        dismiss()
    }
}
