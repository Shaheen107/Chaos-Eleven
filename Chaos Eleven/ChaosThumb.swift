import SwiftUI

// ======================================================
// MARK: - 🔥 Chaos Color Palette
// ======================================================
extension Color {
    // Primary Brand Colors
    static let chaosOrange = Color(hex: "E5670D")
    static let chaosBlack = Color(hex: "000000")
    
    // Dark Shades
    static let chaosDarkGray = Color(hex: "0A0A0A")
    static let chaosCharcoal = Color(hex: "1A1A1A")
    static let chaosDark = Color(hex: "0D0D0D")
    
    // Orange Variations
    static let chaosLightOrange = Color(hex: "FF7A1F")
    static let chaosDarkOrange = Color(hex: "C55A0B")
    static let chaosGlow = Color(hex: "FF8C3A")
    
    // Accent Colors
    static let chaosElectric = Color(hex: "00E5FF")
    static let chaosPurple = Color(hex: "B026FF")
    static let chaosYellow = Color(hex: "FFD600")
    static let chaosRed = Color(hex: "FF0844")
    static let chaosGreen = Color(hex: "00FF88")
    
    // Text Colors
    static let chaosWhite = Color(hex: "FFFFFF")
    static let chaosGrayText = Color(hex: "A0A0A0")
    static let chaosLightText = Color(hex: "E0E0E0")
    
    init(hex: String) {
        let cleaned = hex.replacingOccurrences(of: "#", with: "")
        var rgb: UInt64 = 0
        Scanner(string: cleaned).scanHexInt64(&rgb)
        self.init(
            red: Double((rgb >> 16) & 0xFF) / 255,
            green: Double((rgb >> 8) & 0xFF) / 255,
            blue: Double(rgb & 0xFF) / 255
        )
    }
}

// ======================================================
// MARK: - 🌪️ Chaos Energy Background
// ======================================================
struct ChaosEnergyBackground: View {
    var body: some View {
        ZStack {
            // Pure black base
            Color.chaosBlack
            
            // Orange energy swirls
            RadialGradient(
                colors: [
                    Color.chaosOrange.opacity(0.25),
                    Color.chaosOrange.opacity(0.08),
                    Color.clear
                ],
                center: .topLeading,
                startRadius: 20,
                endRadius: 500
            )
            
            RadialGradient(
                colors: [
                    Color.chaosOrange.opacity(0.20),
                    Color.chaosOrange.opacity(0.05),
                    Color.clear
                ],
                center: .bottomTrailing,
                startRadius: 30,
                endRadius: 450
            )
            
            // Electric accents
            RadialGradient(
                colors: [
                    Color.chaosElectric.opacity(0.08),
                    Color.clear
                ],
                center: .center,
                startRadius: 50,
                endRadius: 400
            )
            
            // Animated lightning effect overlay
            LinearGradient(
                colors: [
                    Color.chaosOrange.opacity(0.03),
                    Color.clear,
                    Color.chaosOrange.opacity(0.03)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        }
        .ignoresSafeArea()
    }
}

// ======================================================
// MARK: - ⚡ Chaos Premium Card
// ======================================================
struct ChaosCard<Content: View>: View {
    let content: Content
    let glowColor: Color
    
    init(glowColor: Color = .chaosOrange, @ViewBuilder content: () -> Content) {
        self.glowColor = glowColor
        self.content = content()
    }
    
    var body: some View {
        VStack(spacing: 0) { content }
            .background(
                ZStack {
                    // Base card
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.chaosCharcoal)
                    
                    // Inner glow
                    RoundedRectangle(cornerRadius: 20)
                        .fill(
                            LinearGradient(
                                colors: [
                                    glowColor.opacity(0.15),
                                    Color.clear
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                    
                    // Border with gradient
                    RoundedRectangle(cornerRadius: 20)
                        .strokeBorder(
                            LinearGradient(
                                colors: [
                                    glowColor.opacity(0.8),
                                    glowColor.opacity(0.3),
                                    glowColor.opacity(0.6)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 2
                        )
                }
            )
            .shadow(color: glowColor.opacity(0.4), radius: 20, x: 0, y: 10)
            .shadow(color: glowColor.opacity(0.2), radius: 40, x: 0, y: 20)
    }
}

// ======================================================
// MARK: - 🔥 Chaos Header
// ======================================================
struct ChaosHeader: View {
    let title: String
    let subtitle: String
    let imageData: Data?
    let icon: String
    let accentColor: Color
    
    var body: some View {
        ZStack {
            // Dynamic gradient background
            LinearGradient(
                colors: [
                    Color.chaosOrange,
                    accentColor,
                    Color.chaosOrange.opacity(0.8)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .frame(height: 140)
            
            // Diagonal stripes overlay
            GeometryReader { geo in
                Path { path in
                    let stripeWidth: CGFloat = 3
                    let spacing: CGFloat = 20
                    for i in stride(from: -geo.size.height, to: geo.size.width + geo.size.height, by: spacing) {
                        path.move(to: CGPoint(x: i, y: 0))
                        path.addLine(to: CGPoint(x: i + geo.size.height, y: geo.size.height))
                    }
                }
                .stroke(Color.white.opacity(0.08), lineWidth: 3)
            }
            .frame(height: 140)
            
            // Content
            HStack(spacing: 18) {
                // Image or Icon
                ZStack {
                    // Hexagon background
                    Circle()
                        .fill(Color.black.opacity(0.3))
                        .frame(width: 90, height: 90)
                    
                    Circle()
                        .stroke(Color.white.opacity(0.3), lineWidth: 3)
                        .frame(width: 90, height: 90)
                    
                    if let data = imageData, let ui = UIImage(data: data) {
                        Image(uiImage: ui)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 80, height: 80)
                            .clipShape(Circle())
                    } else {
                        Image(systemName: icon)
                            .font(.system(size: 38, weight: .bold))
                            .foregroundColor(.white)
                    }
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    Text(title)
                        .font(.system(size: 24, weight: .black))
                        .foregroundColor(.white)
                        .lineLimit(1)
                        .textCase(.uppercase)
                        .shadow(color: .black.opacity(0.5), radius: 4, x: 0, y: 2)
                    
                    Text(subtitle)
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.white.opacity(0.95))
                        .lineLimit(1)
                }
                
                Spacer()
            }
            .padding(.horizontal, 20)
        }
        .frame(height: 140)
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }
}

// ======================================================
// MARK: - ⚡ Chaos Stats Lightning
// ======================================================
struct ChaosStatsLightning: View {
    let items: [(label: String, value: String, color: Color)]
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(items.indices, id: \.self) { i in
                VStack(spacing: 10) {
                    // Lightning bolt icon
                    Image(systemName: "bolt.fill")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(items[i].color)
                    
                    // Value
                    Text(items[i].value)
                        .font(.system(size: 26, weight: .black))
                        .foregroundColor(items[i].color)
                        .shadow(color: items[i].color.opacity(0.5), radius: 8, x: 0, y: 0)
                    
                    // Label
                    Text(items[i].label)
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(.chaosGrayText)
                        .textCase(.uppercase)
                        .tracking(1)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 18)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.chaosDark)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(items[i].color.opacity(0.3), lineWidth: 1)
                        )
                )
                
                if i < items.count - 1 {
                    Spacer()
                        .frame(width: 8)
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
    }
}

// ======================================================
// MARK: - 🎯 Chaos Meter Bar
// ======================================================
struct ChaosMeterBar: View {
    let label: String
    let value: Int
    let maxValue: Int = 100
    let color: Color
    let icon: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 10) {
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(color)
                
                Text(label)
                    .font(.system(size: 13, weight: .bold))
                    .foregroundColor(.chaosLightText)
                    .textCase(.uppercase)
                
                Spacer()
                
                Text("\(value)")
                    .font(.system(size: 18, weight: .black))
                    .foregroundColor(color)
            }
            
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    // Background track
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.chaosDark)
                        .frame(height: 10)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(color.opacity(0.3), lineWidth: 1)
                        )
                    
                    // Progress bar
                    RoundedRectangle(cornerRadius: 8)
                        .fill(
                            LinearGradient(
                                colors: [color, color.opacity(0.7)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: geometry.size.width * CGFloat(value) / CGFloat(maxValue), height: 10)
                        .shadow(color: color.opacity(0.6), radius: 6, x: 0, y: 0)
                }
            }
            .frame(height: 10)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 8)
    }
}

// ======================================================
// MARK: - 🔥 Chaos Info Badge
// ======================================================
struct ChaosInfoBadge: View {
    let icon: String
    let label: String
    let value: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 14) {
            // Icon container
            ZStack {
                Circle()
                    .fill(color.opacity(0.15))
                    .frame(width: 48, height: 48)
                
                Circle()
                    .stroke(color.opacity(0.5), lineWidth: 2)
                    .frame(width: 48, height: 48)
                
                Image(systemName: icon)
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(color)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(label)
                    .font(.system(size: 11, weight: .bold))
                    .foregroundColor(.chaosGrayText)
                    .textCase(.uppercase)
                
                Text(value)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.chaosWhite)
                    .lineLimit(2)
            }
            
            Spacer()
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
    }
}

// ======================================================
// MARK: - ⚡ Chaos Toggle Card
// ======================================================
struct ChaosToggleCard: View {
    let icon: String
    let label: String
    let enabled: Bool
    
    var body: some View {
        VStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(enabled ? Color.chaosOrange.opacity(0.2) : Color.chaosDark)
                    .frame(width: 60, height: 60)
                
                Circle()
                    .stroke(enabled ? Color.chaosOrange : Color.chaosGrayText.opacity(0.3), lineWidth: 2)
                    .frame(width: 60, height: 60)
                
                Image(systemName: icon)
                    .font(.system(size: 26, weight: .bold))
                    .foregroundColor(enabled ? .chaosOrange : .chaosGrayText)
            }
            
            Text(label)
                .font(.system(size: 11, weight: .bold))
                .foregroundColor(.chaosLightText)
                .textCase(.uppercase)
                .multilineTextAlignment(.center)
                .lineLimit(2)
            
            Text(enabled ? "ON" : "OFF")
                .font(.system(size: 12, weight: .black))
                .foregroundColor(enabled ? .chaosGreen : .chaosRed)
                .padding(.horizontal, 14)
                .padding(.vertical, 4)
                .background(
                    Capsule()
                        .fill(enabled ? Color.chaosGreen.opacity(0.15) : Color.chaosRed.opacity(0.15))
                )
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .background(Color.chaosDark)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(enabled ? Color.chaosOrange.opacity(0.3) : Color.chaosGrayText.opacity(0.2), lineWidth: 1)
        )
    }
}

// ======================================================
// MARK: - 🎨 Chaos Footer
// ======================================================
struct ChaosFooter: View {
    let text: String
    let icon: String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(.chaosOrange)
            
            Text(text)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.chaosLightText)
                .lineLimit(2)
            
            Spacer()
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .background(
            LinearGradient(
                colors: [
                    Color.chaosOrange.opacity(0.12),
                    Color.chaosOrange.opacity(0.05)
                ],
                startPoint: .leading,
                endPoint: .trailing
            )
        )
    }
}

// ======================================================
// MARK: - 🔥 Floating Chaos Button
// ======================================================
struct ChaosFloatingButton: View {
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            ZStack {
                // Outer glow
                Circle()
                    .fill(Color.chaosOrange.opacity(0.3))
                    .frame(width: 70, height: 70)
                    .blur(radius: 10)
                
                // Main circle
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [Color.chaosOrange, Color.chaosDarkOrange],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 64, height: 64)
                    .shadow(color: Color.chaosOrange.opacity(0.6), radius: 15, y: 8)
                
                // Plus icon
                Image(systemName: "plus")
                    .font(.system(size: 26, weight: .black))
                    .foregroundColor(.white)
            }
        }
    }
}

// ======================================================
// MARK: - 🔍 Chaos Search Bar
// ======================================================
struct ChaosSearchBar: View {
    @Binding var text: String
    let placeholder: String
    
    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(.chaosOrange)
            
            TextField(placeholder, text: $text)
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(.chaosWhite)
                .autocapitalization(.none)
                .disableAutocorrection(true)
            
            if !text.isEmpty {
                Button {
                    text = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 18))
                        .foregroundColor(.chaosGrayText)
                }
            }
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 14)
        .background(Color.chaosCharcoal)
        .cornerRadius(14)
        .overlay(
            RoundedRectangle(cornerRadius: 14)
                .stroke(
                    LinearGradient(
                        colors: [Color.chaosOrange.opacity(0.5), Color.chaosOrange.opacity(0.2)],
                        startPoint: .leading,
                        endPoint: .trailing
                    ),
                    lineWidth: 2
                )
        )
    }
}

// ======================================================
// MARK: - ⚡ Chaos Empty State
// ======================================================
struct ChaosEmptyState: View {
    let icon: String
    let title: String
    let message: String
    
    var body: some View {
        VStack(spacing: 24) {
            ZStack {
                // Glowing circle
                Circle()
                    .fill(Color.chaosOrange.opacity(0.1))
                    .frame(width: 140, height: 140)
                
                Circle()
                    .stroke(
                        LinearGradient(
                            colors: [Color.chaosOrange, Color.chaosOrange.opacity(0.3)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 3
                    )
                    .frame(width: 140, height: 140)
                
                Image(systemName: icon)
                    .font(.system(size: 56, weight: .bold))
                    .foregroundColor(.chaosOrange)
            }
            .shadow(color: Color.chaosOrange.opacity(0.3), radius: 30, x: 0, y: 10)
            
            VStack(spacing: 10) {
                Text(title)
                    .font(.system(size: 24, weight: .black))
                    .foregroundColor(.chaosWhite)
                    .textCase(.uppercase)
                
                Text(message)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(.chaosGrayText)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 50)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}


import SwiftUI

// ======================================================
// MARK: - 1️⃣ Chaos Rules List View
// ======================================================
struct ChaosRuleListView: View {
    @EnvironmentObject var manager: ChaosRuleManager
    @State private var showAdd = false
    @State private var searchText = ""
    
    var filteredRules: [ChaosRuleEntry] {
        if searchText.isEmpty {
            return manager.entries
        }
        return manager.entries.filter { rule in
            rule.ruleName.localizedCaseInsensitiveContains(searchText) ||
            rule.ruleCategory.localizedCaseInsensitiveContains(searchText) ||
            rule.shortDescription.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    var body: some View {
        NavigationView {
            ZStack(alignment: .bottomTrailing) {
                ChaosEnergyBackground()
                
                VStack(spacing: 0) {
                    // Search Bar
                    ChaosSearchBar(text: $searchText, placeholder: "Search chaos rules...")
                        .padding(.horizontal, 18)
                        .padding(.top, 18)
                        .padding(.bottom, 12)
                    
                    // Rules List
                    if filteredRules.isEmpty {
                        if searchText.isEmpty {
                            ChaosEmptyState(
                                icon: "wand.and.stars",
                                title: "No Rules Yet",
                                message: "Create your first chaos rule and unleash the madness!"
                            )
                        } else {
                            ChaosEmptyState(
                                icon: "magnifyingglass",
                                title: "No Results",
                                message: "No chaos rules match '\(searchText)'"
                            )
                        }
                    } else {
                        ScrollView {
                            LazyVStack(spacing: 16) {
                                ForEach(filteredRules) { entry in
                                    NavigationLink {
                                        AddEditChaosRuleView(entryToEdit: entry)
                                            .environmentObject(manager)
                                    } label: {
                                        ChaosRuleCard(entry: entry)
                                            .contextMenu {
                                                Button(role: .destructive) {
                                                    deleteRule(entry)
                                                } label: {
                                                    Label("Delete Rule", systemImage: "trash.fill")
                                                }
                                            }
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                            .padding(.horizontal, 18)
                            .padding(.top, 8)
                            .padding(.bottom, 100)
                        }
                    }
                }
                
                // Floating Add Button
                ChaosFloatingButton {
                    showAdd = true
                }
                .padding(.trailing, 22)
                .padding(.bottom, 22)
            }
            .navigationTitle("Chaos Rules")
            .navigationBarTitleDisplayMode(.large)
            .toolbarBackground(Color.chaosBlack, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .sheet(isPresented: $showAdd) {
                AddEditChaosRuleView(entryToEdit: nil)
                    .environmentObject(manager)
            }
        }
        .preferredColorScheme(.dark)
    }
    
    private func deleteRule(_ entry: ChaosRuleEntry) {
        withAnimation(.spring(response: 0.35, dampingFraction: 0.7)) {
            if let index = manager.entries.firstIndex(where: { $0.id == entry.id }) {
                manager.deleteItem(at: IndexSet(integer: index))
            }
        }
    }
}

// ======================================================
// MARK: - Chaos Rule Card
// ======================================================
struct ChaosRuleCard: View {
    let entry: ChaosRuleEntry
    
    var body: some View {
        ChaosCard(glowColor: .chaosOrange) {
            // Header
            ChaosHeader(
                title: entry.ruleName,
                subtitle: "\(entry.ruleCategory) • Chaos Level \(entry.chaosIntensityLevel)",
                imageData: entry.ruleImageData,
                icon: "wand.and.stars",
                accentColor: .chaosPurple
            )
            
            // Stats Lightning
            ChaosStatsLightning(items: [
                ("BALLS", "\(entry.ballCount)", .chaosYellow),
                ("GOAL SIZE", String(format: "%.1fx", entry.goalSizeModifier), .chaosElectric),
                ("SCORING", String(format: "%.1fx", entry.scoringMultiplier), .chaosGreen)
            ])
            
            Divider()
                .background(Color.chaosOrange.opacity(0.3))
                .padding(.horizontal, 20)
            
            // Toggle Cards
            VStack(spacing: 10) {
                HStack(spacing: 10) {
                    ChaosToggleCard(
                        icon: "snowflake",
                        label: "Time Freeze",
                        enabled: entry.timeFreezeEnabled
                    )
                    
                    ChaosToggleCard(
                        icon: "arrow.uturn.backward.circle.fill",
                        label: "Reverse Play",
                        enabled: entry.reversePlayEnabled
                    )
                }
                
                HStack(spacing: 10) {
                    ChaosToggleCard(
                        icon: "arrow.triangle.swap",
                        label: "Random Kicks",
                        enabled: entry.randomKickDirection
                    )
                    
                    ChaosToggleCard(
                        icon: "bolt.horizontal.fill",
                        label: "High Intensity",
                        enabled: entry.chaosIntensityLevel > 70
                    )
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .background(Color.chaosDarkGray)
            
            Divider()
                .background(Color.chaosOrange.opacity(0.3))
            
            // Chaos Meters
            VStack(spacing: 12) {
                ChaosMeterBar(
                    label: "Chaos Intensity",
                    value: entry.chaosIntensityLevel,
                    color: .chaosOrange,
                    icon: "flame.fill"
                )
                
                ChaosMeterBar(
                    label: "Fairness Rating",
                    value: entry.fairnessRating,
                    color: entry.fairnessRating > 50 ? .chaosGreen : .chaosRed,
                    icon: "scale.3d"
                )
                
                ChaosMeterBar(
                    label: "Foul Effect",
                    value: entry.foulEffectLevel,
                    color: .chaosYellow,
                    icon: "exclamationmark.triangle.fill"
                )
            }
            .padding(.vertical, 12)
            .background(Color.chaosDarkGray)
            
            // Footer
            if !entry.shortDescription.isEmpty {
                ChaosFooter(
                    text: entry.shortDescription,
                    icon: "doc.text.fill"
                )
            }
        }
    }
}



import SwiftUI

// ======================================================
// MARK: - 2️⃣ Team Adaptability List View
// ======================================================
struct ChaosTeamAdaptabilityListView: View {
    @EnvironmentObject var manager: ChaosTeamAdaptabilityManager
    @State private var showAdd = false
    @State private var searchText = ""
    
    var filteredTeams: [ChaosTeamAdaptabilityEntry] {
        if searchText.isEmpty {
            return manager.entries
        }
        return manager.entries.filter { team in
            team.teamName.localizedCaseInsensitiveContains(searchText) ||
            team.managerName.localizedCaseInsensitiveContains(searchText) ||
            team.formationStyle.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    var body: some View {
        NavigationView {
            ZStack(alignment: .bottomTrailing) {
                ChaosEnergyBackground()
                
                VStack(spacing: 0) {
                    // Search Bar
                    ChaosSearchBar(text: $searchText, placeholder: "Search teams...")
                        .padding(.horizontal, 18)
                        .padding(.top, 18)
                        .padding(.bottom, 12)
                    
                    // Teams List
                    if filteredTeams.isEmpty {
                        if searchText.isEmpty {
                            ChaosEmptyState(
                                icon: "shield.lefthalf.filled",
                                title: "No Teams Yet",
                                message: "Add teams and analyze their chaos adaptability!"
                            )
                        } else {
                            ChaosEmptyState(
                                icon: "magnifyingglass",
                                title: "No Results",
                                message: "No teams match '\(searchText)'"
                            )
                        }
                    } else {
                        ScrollView {
                            LazyVStack(spacing: 16) {
                                ForEach(filteredTeams) { entry in
                                    NavigationLink {
                                        AddEditChaosTeamAdaptabilityView(entryToEdit: entry)
                                            .environmentObject(manager)
                                    } label: {
                                        ChaosTeamAdaptabilityCard(entry: entry)
                                            .contextMenu {
                                                Button(role: .destructive) {
                                                    deleteTeam(entry)
                                                } label: {
                                                    Label("Delete Team", systemImage: "trash.fill")
                                                }
                                            }
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                            .padding(.horizontal, 18)
                            .padding(.top, 8)
                            .padding(.bottom, 100)
                        }
                    }
                }
                
                // Floating Add Button
                ChaosFloatingButton {
                    showAdd = true
                }
                .padding(.trailing, 22)
                .padding(.bottom, 22)
            }
            .navigationTitle("Adaptability")
            .navigationBarTitleDisplayMode(.large)
            .toolbarBackground(Color.chaosBlack, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .sheet(isPresented: $showAdd) {
                AddEditChaosTeamAdaptabilityView(entryToEdit: nil)
                    .environmentObject(manager)
            }
        }
        .preferredColorScheme(.dark)
    }
    
    private func deleteTeam(_ entry: ChaosTeamAdaptabilityEntry) {
        withAnimation(.spring(response: 0.35, dampingFraction: 0.7)) {
            if let index = manager.entries.firstIndex(where: { $0.id == entry.id }) {
                manager.deleteItem(at: IndexSet(integer: index))
            }
        }
    }
}

// ======================================================
// MARK: - Team Adaptability Card
// ======================================================
struct ChaosTeamAdaptabilityCard: View {
    let entry: ChaosTeamAdaptabilityEntry
    
    var overallScore: Int {
        (entry.adaptabilityScore + entry.tacticalFlexibility + entry.improvisationAbility + entry.mentalResilience + entry.disciplineControl) / 5
    }
    
    var body: some View {
        ChaosCard(glowColor: .chaosElectric) {
            // Header
            ChaosHeader(
                title: entry.teamName,
                subtitle: "\(entry.formationStyle) • Experience \(entry.experienceLevel)",
                imageData: entry.teamLogoData,
                icon: "shield.lefthalf.filled",
                accentColor: .chaosGreen
            )
            
            // Overall Score Badge
            HStack {
                Spacer()
                
                VStack(spacing: 8) {
                    Text("\(overallScore)")
                        .font(.system(size: 42, weight: .black))
                        .foregroundColor(.chaosOrange)
                        .shadow(color: .chaosOrange.opacity(0.6), radius: 10, x: 0, y: 0)
                    
                    Text("OVERALL")
                        .font(.system(size: 11, weight: .black))
                        .foregroundColor(.chaosGrayText)
                        .tracking(2)
                    
                    Text("ADAPTABILITY")
                        .font(.system(size: 9, weight: .bold))
                        .foregroundColor(.chaosGrayText)
                        .tracking(1)
                }
                .padding(.horizontal, 28)
                .padding(.vertical, 18)
                .background(
                    ZStack {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.chaosDark)
                        
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(
                                LinearGradient(
                                    colors: [Color.chaosOrange, Color.chaosElectric],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 2
                            )
                    }
                )
                
                Spacer()
            }
            .padding(.vertical, 20)
            .background(Color.chaosDarkGray)
            
            // Stats Grid
            ChaosStatsLightning(items: [
                ("ADAPT", "\(entry.adaptabilityScore)", .chaosGreen),
                ("FLEX", "\(entry.tacticalFlexibility)", .chaosElectric),
                ("IMPROV", "\(entry.improvisationAbility)", .chaosYellow)
            ])
            
            Divider()
                .background(Color.chaosElectric.opacity(0.3))
                .padding(.horizontal, 20)
            
            // Detailed Meters
            VStack(spacing: 12) {
                ChaosMeterBar(
                    label: "Mental Resilience",
                    value: entry.mentalResilience,
                    color: .chaosPurple,
                    icon: "brain.head.profile"
                )
                
                ChaosMeterBar(
                    label: "Discipline Control",
                    value: entry.disciplineControl,
                    color: .chaosElectric,
                    icon: "shield.checkered"
                )
                
                ChaosMeterBar(
                    label: "Preferred Chaos",
                    value: entry.preferredChaosLevel,
                    color: .chaosOrange,
                    icon: "gauge.high"
                )
            }
            .padding(.vertical, 16)
            .background(Color.chaosDarkGray)
            
            Divider()
                .background(Color.chaosElectric.opacity(0.3))
            
            // Info Badges
            VStack(spacing: 10) {
                ChaosInfoBadge(
                    icon: "person.fill.badge.plus",
                    label: "Manager",
                    value: entry.managerName.isEmpty ? "Not assigned" : entry.managerName,
                    color: .chaosYellow
                )
                
                if !entry.strengthUnderChaos.isEmpty {
                    ChaosInfoBadge(
                        icon: "star.fill",
                        label: "Strength Under Chaos",
                        value: entry.strengthUnderChaos,
                        color: .chaosGreen
                    )
                }
                
                if !entry.reactionToRuleChanges.isEmpty {
                    ChaosInfoBadge(
                        icon: "arrow.triangle.2.circlepath",
                        label: "Reaction Style",
                        value: entry.reactionToRuleChanges,
                        color: .chaosElectric
                    )
                }
            }
            .background(Color.chaosDarkGray)
            
            // Footer
            if !entry.weaknessUnderChaos.isEmpty {
                ChaosFooter(
                    text: "Weakness: \(entry.weaknessUnderChaos)",
                    icon: "exclamationmark.triangle.fill"
                )
            }
        }
    }
}


import SwiftUI

// ======================================================
// MARK: - 3️⃣ Chaos Modes List View
// ======================================================
struct ChaosModeListView: View {
    @EnvironmentObject var manager: ChaosModeManager
    @State private var showAdd = false
    @State private var searchText = ""
    
    var filteredModes: [ChaosModeEntry] {
        if searchText.isEmpty {
            return manager.entries
        }
        return manager.entries.filter { mode in
            mode.modeName.localizedCaseInsensitiveContains(searchText) ||
            mode.themeName.localizedCaseInsensitiveContains(searchText) ||
            mode.description.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    var body: some View {
        NavigationView {
            ZStack(alignment: .bottomTrailing) {
                ChaosEnergyBackground()
                
                VStack(spacing: 0) {
                    // Search Bar
                    ChaosSearchBar(text: $searchText, placeholder: "Search chaos modes...")
                        .padding(.horizontal, 18)
                        .padding(.top, 18)
                        .padding(.bottom, 12)
                    
                    // Modes List
                    if filteredModes.isEmpty {
                        if searchText.isEmpty {
                            ChaosEmptyState(
                                icon: "sparkles.rectangle.stack",
                                title: "No Modes Yet",
                                message: "Design custom chaos modes for epic battles!"
                            )
                        } else {
                            ChaosEmptyState(
                                icon: "magnifyingglass",
                                title: "No Results",
                                message: "No modes match '\(searchText)'"
                            )
                        }
                    } else {
                        ScrollView {
                            LazyVStack(spacing: 16) {
                                ForEach(filteredModes) { entry in
                                    NavigationLink {
                                        AddEditChaosModeView(entryToEdit: entry)
                                            .environmentObject(manager)
                                    } label: {
                                        ChaosModeCard(entry: entry)
                                            .contextMenu {
                                                Button(role: .destructive) {
                                                    deleteMode(entry)
                                                } label: {
                                                    Label("Delete Mode", systemImage: "trash.fill")
                                                }
                                            }
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                            .padding(.horizontal, 18)
                            .padding(.top, 8)
                            .padding(.bottom, 100)
                        }
                    }
                }
                
                // Floating Add Button
                ChaosFloatingButton {
                    showAdd = true
                }
                .padding(.trailing, 22)
                .padding(.bottom, 22)
            }
            .navigationTitle("Chaos Modes")
            .navigationBarTitleDisplayMode(.large)
            .toolbarBackground(Color.chaosBlack, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .sheet(isPresented: $showAdd) {
                AddEditChaosModeView(entryToEdit: nil)
                    .environmentObject(manager)
            }
        }
        .preferredColorScheme(.dark)
    }
    
    private func deleteMode(_ entry: ChaosModeEntry) {
        withAnimation(.spring(response: 0.35, dampingFraction: 0.7)) {
            if let index = manager.entries.firstIndex(where: { $0.id == entry.id }) {
                manager.deleteItem(at: IndexSet(integer: index))
            }
        }
    }
}

// ======================================================
// MARK: - Chaos Mode Card
// ======================================================
struct ChaosModeCard: View {
    let entry: ChaosModeEntry
    
    var difficultyColor: Color {
        switch entry.difficultyRating {
        case 0..<30: return .chaosGreen
        case 30..<60: return .chaosYellow
        case 60..<80: return .chaosOrange
        default: return .chaosRed
        }
    }
    
    var body: some View {
        ChaosCard(glowColor: .chaosPurple) {
            // Header with Poster
            if let data = entry.modePosterData, let ui = UIImage(data: data) {
                ZStack {
                    Image(uiImage: ui)
                        .resizable()
                        .scaledToFill()
                        .frame(height: 160)
                        .clipped()
                        .overlay(
                            LinearGradient(
                                colors: [
                                    Color.clear,
                                    Color.chaosBlack.opacity(0.6),
                                    Color.chaosBlack.opacity(0.9)
                                ],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                    
                    VStack {
                        Spacer()
                        HStack {
                            VStack(alignment: .leading, spacing: 8) {
                                Text(entry.modeName)
                                    .font(.system(size: 26, weight: .black))
                                    .foregroundColor(.white)
                                    .textCase(.uppercase)
                                    .shadow(color: .black.opacity(0.8), radius: 8, x: 0, y: 4)
                                
                                Text(entry.themeName)
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundColor(.chaosOrange)
                                    .textCase(.uppercase)
                            }
                            Spacer()
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 16)
                    }
                }
                .frame(height: 160)
                .clipShape(RoundedRectangle(cornerRadius: 20))
            } else {
                // Default Header
                ChaosHeader(
                    title: entry.modeName,
                    subtitle: entry.themeName,
                    imageData: nil,
                    icon: "sparkles.rectangle.stack",
                    accentColor: .chaosPurple
                )
            }
            
            // Difficulty & Duration Badge
            HStack(spacing: 16) {
                VStack(spacing: 6) {
                    HStack(spacing: 6) {
                        ForEach(0..<5) { i in
                            Image(systemName: i < (entry.difficultyRating / 20) ? "flame.fill" : "flame")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(i < (entry.difficultyRating / 20) ? difficultyColor : .chaosGrayText)
                        }
                    }
                    
                    Text("DIFFICULTY")
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(.chaosGrayText)
                        .tracking(1)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(Color.chaosDark)
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(difficultyColor.opacity(0.3), lineWidth: 1)
                )
                
                VStack(spacing: 6) {
                    Text("\(entry.matchDurationMinutes)")
                        .font(.system(size: 28, weight: .black))
                        .foregroundColor(.chaosElectric)
                    
                    Text("MINUTES")
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(.chaosGrayText)
                        .tracking(1)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(Color.chaosDark)
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.chaosElectric.opacity(0.3), lineWidth: 1)
                )
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .background(Color.chaosDarkGray)
            
            // Stats Lightning
            ChaosStatsLightning(items: [
                ("DENSITY", "\(entry.chaosDensityLevel)", .chaosOrange),
                ("BALANCE", "\(entry.skillVsChaosBalance)", .chaosPurple),
                ("COMPLEX", "\(entry.ruleComplexityLevel)", .chaosYellow)
            ])
            
            Divider()
                .background(Color.chaosPurple.opacity(0.3))
                .padding(.horizontal, 20)
            
            // Configuration Grid
            VStack(spacing: 12) {
                HStack(spacing: 12) {
                    ConfigBadge(
                        icon: "person.3.fill",
                        label: "Max Teams",
                        value: "\(entry.maxTeamsAllowed)",
                        color: .chaosGreen
                    )
                    
                    ConfigBadge(
                        icon: "clock.arrow.2.circlepath",
                        label: "Halves",
                        value: "\(entry.halvesCount)",
                        color: .chaosElectric
                    )
                }
                
                HStack(spacing: 12) {
                    ConfigBadge(
                        icon: "arrow.left.arrow.right",
                        label: "Subs",
                        value: "\(entry.allowedSubstitutions)",
                        color: .chaosYellow
                    )
                    
                    ConfigBadge(
                        icon: entry.overtimeEnabled ? "clock.badge.checkmark.fill" : "clock.badge.xmark.fill",
                        label: "Overtime",
                        value: entry.overtimeEnabled ? "YES" : "NO",
                        color: entry.overtimeEnabled ? .chaosGreen : .chaosRed
                    )
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .background(Color.chaosDarkGray)
            
            Divider()
                .background(Color.chaosPurple.opacity(0.3))
            
            // Info Section
            VStack(spacing: 10) {
                if !entry.recommendedExperience.isEmpty {
                    ChaosInfoBadge(
                        icon: "star.circle.fill",
                        label: "Recommended For",
                        value: entry.recommendedExperience,
                        color: .chaosYellow
                    )
                }
                
                if entry.penaltyRulesModified {
                    ChaosInfoBadge(
                        icon: "target",
                        label: "Special Feature",
                        value: "Modified Penalty Rules",
                        color: .chaosPurple
                    )
                }
            }
            .background(Color.chaosDarkGray)
            
            // Footer Description
            if !entry.description.isEmpty {
                ChaosFooter(
                    text: entry.description,
                    icon: "text.book.closed.fill"
                )
            }
        }
    }
}

// ======================================================
// MARK: - Config Badge Component
// ======================================================
struct ConfigBadge: View {
    let icon: String
    let label: String
    let value: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(color)
                .frame(width: 24)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(label)
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(.chaosGrayText)
                    .textCase(.uppercase)
                
                Text(value)
                    .font(.system(size: 15, weight: .black))
                    .foregroundColor(.chaosWhite)
            }
            
            Spacer()
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(Color.chaosDark)
        .cornerRadius(10)
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(color.opacity(0.3), lineWidth: 1)
        )
    }
}


import SwiftUI

// ======================================================
// MARK: - 4️⃣ Chaos Matches List View
// ======================================================
struct ChaosMatchListView: View {
    @EnvironmentObject var manager: ChaosMatchManager
    @State private var showAdd = false
    @State private var searchText = ""
    
    var filteredMatches: [ChaosMatchEntry] {
        if searchText.isEmpty {
            return manager.entries
        }
        return manager.entries.filter { match in
            match.matchTitle.localizedCaseInsensitiveContains(searchText) ||
            match.teamAName.localizedCaseInsensitiveContains(searchText) ||
            match.teamBName.localizedCaseInsensitiveContains(searchText) ||
            match.modeNameUsed.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    var body: some View {
        NavigationView {
            ZStack(alignment: .bottomTrailing) {
                ChaosEnergyBackground()
                
                VStack(spacing: 0) {
                    // Search Bar
                    ChaosSearchBar(text: $searchText, placeholder: "Search chaos matches...")
                        .padding(.horizontal, 18)
                        .padding(.top, 18)
                        .padding(.bottom, 12)
                    
                    // Matches List
                    if filteredMatches.isEmpty {
                        if searchText.isEmpty {
                            ChaosEmptyState(
                                icon: "bolt.horizontal.fill",
                                title: "No Matches Yet",
                                message: "Record your first chaos match and witness the madness!"
                            )
                        } else {
                            ChaosEmptyState(
                                icon: "magnifyingglass",
                                title: "No Results",
                                message: "No matches found for '\(searchText)'"
                            )
                        }
                    } else {
                        ScrollView {
                            LazyVStack(spacing: 16) {
                                ForEach(filteredMatches) { entry in
                                    NavigationLink {
                                        AddEditChaosMatchView(entryToEdit: entry)
                                            .environmentObject(manager)
                                    } label: {
                                        ChaosMatchCard(entry: entry)
                                            .contextMenu {
                                                Button(role: .destructive) {
                                                    deleteMatch(entry)
                                                } label: {
                                                    Label("Delete Match", systemImage: "trash.fill")
                                                }
                                            }
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                            .padding(.horizontal, 18)
                            .padding(.top, 8)
                            .padding(.bottom, 100)
                        }
                    }
                }
                
                // Floating Add Button
                ChaosFloatingButton {
                    showAdd = true
                }
                .padding(.trailing, 22)
                .padding(.bottom, 22)
            }
            .navigationTitle("Chaos Matches")
            .navigationBarTitleDisplayMode(.large)
            .toolbarBackground(Color.chaosBlack, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .sheet(isPresented: $showAdd) {
                AddEditChaosMatchView(entryToEdit: nil)
                    .environmentObject(manager)
            }
        }
        .preferredColorScheme(.dark)
    }
    
    private func deleteMatch(_ entry: ChaosMatchEntry) {
        withAnimation(.spring(response: 0.35, dampingFraction: 0.7)) {
            if let index = manager.entries.firstIndex(where: { $0.id == entry.id }) {
                manager.deleteItem(at: IndexSet(integer: index))
            }
        }
    }
}

// ======================================================
// MARK: - Chaos Match Card (Battle Style)
// ======================================================
struct ChaosMatchCard: View {
    let entry: ChaosMatchEntry
    
    var winnerColor: Color {
        if entry.finalScoreTeamA > entry.finalScoreTeamB {
            return .chaosGreen
        } else if entry.finalScoreTeamB > entry.finalScoreTeamA {
            return .chaosRed
        } else {
            return .chaosYellow
        }
    }
    
    var body: some View {
        ChaosCard(glowColor: winnerColor) {
            // Match Banner Header
            if let data = entry.matchBannerData, let ui = UIImage(data: data) {
                ZStack {
                    Image(uiImage: ui)
                        .resizable()
                        .scaledToFill()
                        .frame(height: 180)
                        .clipped()
                        .overlay(
                            ZStack {
                                LinearGradient(
                                    colors: [
                                        Color.clear,
                                        Color.chaosBlack.opacity(0.4),
                                        Color.chaosBlack.opacity(0.95)
                                    ],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                                
                                // Chaos effect overlay
                                LinearGradient(
                                    colors: [
                                        Color.chaosOrange.opacity(0.3),
                                        Color.clear,
                                        Color.chaosElectric.opacity(0.2)
                                    ],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            }
                        )
                    
                    VStack {
                        Spacer()
                        
                        // Match Title
                        Text(entry.matchTitle)
                            .font(.system(size: 20, weight: .black))
                            .foregroundColor(.white)
                            .textCase(.uppercase)
                            .shadow(color: .chaosOrange.opacity(0.8), radius: 10, x: 0, y: 0)
                            .shadow(color: .black.opacity(0.8), radius: 4, x: 0, y: 2)
                        
                        HStack(spacing: 12) {
                            Label(entry.matchDate, systemImage: "calendar.badge.clock")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(.chaosOrange)
                            
                            if !entry.modeNameUsed.isEmpty {
                                Label(entry.modeNameUsed, systemImage: "sparkles")
                                    .font(.system(size: 12, weight: .bold))
                                    .foregroundColor(.chaosElectric)
                            }
                        }
                        .padding(.top, 6)
                    }
                    .padding(.bottom, 20)
                }
                .frame(height: 180)
                .clipShape(RoundedRectangle(cornerRadius: 20))
            } else {
                // Default Header
                ZStack(alignment: .bottom) {
                    LinearGradient(
                        colors: [
                            Color.chaosOrange,
                            Color.chaosElectric,
                            Color.chaosPurple
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    .frame(height: 120)
                    
                    // Striped overlay
                    GeometryReader { geo in
                        Path { path in
                            for i in stride(from: -geo.size.height, to: geo.size.width + geo.size.height, by: 25) {
                                path.move(to: CGPoint(x: i, y: 0))
                                path.addLine(to: CGPoint(x: i + geo.size.height, y: geo.size.height))
                            }
                        }
                        .stroke(Color.white.opacity(0.1), lineWidth: 4)
                    }
                    .frame(height: 120)
                    
                    VStack(spacing: 6) {
                        Text(entry.matchTitle)
                            .font(.system(size: 20, weight: .black))
                            .foregroundColor(.white)
                            .textCase(.uppercase)
                        
                        Text("\(entry.matchDate) • \(entry.modeNameUsed)")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(.white.opacity(0.9))
                    }
                    .padding(.bottom, 16)
                }
                .frame(height: 120)
                .clipShape(RoundedRectangle(cornerRadius: 20))
            }
            
            // VS Battle Section
            VStack(spacing: 0) {
                // Teams & Score
                HStack(spacing: 0) {
                    // Team A
                    VStack(spacing: 12) {
                        Text(entry.teamAName)
                            .font(.system(size: 16, weight: .black))
                            .foregroundColor(.chaosWhite)
                            .textCase(.uppercase)
                            .lineLimit(1)
                        
                        // Score
                        ZStack {
                            Circle()
                                .fill(
                                    entry.finalScoreTeamA > entry.finalScoreTeamB
                                        ? Color.chaosGreen.opacity(0.2)
                                        : Color.chaosDark
                                )
                                .frame(width: 80, height: 80)
                            
                            Circle()
                                .stroke(
                                    entry.finalScoreTeamA > entry.finalScoreTeamB
                                        ? Color.chaosGreen
                                        : Color.chaosGrayText.opacity(0.3),
                                    lineWidth: 3
                                )
                                .frame(width: 80, height: 80)
                            
                            Text("\(entry.finalScoreTeamA)")
                                .font(.system(size: 36, weight: .black))
                                .foregroundColor(
                                    entry.finalScoreTeamA > entry.finalScoreTeamB
                                        ? .chaosGreen
                                        : .chaosWhite
                                )
                        }
                        
                        Text("Adapt: \(entry.teamAAdaptabilityScore)")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundColor(.chaosGrayText)
                    }
                    .frame(maxWidth: .infinity)
                    
                    // VS Divider
                    VStack(spacing: 8) {
                        Image(systemName: "bolt.horizontal.fill")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundColor(.chaosOrange)
                            .shadow(color: .chaosOrange.opacity(0.8), radius: 10, x: 0, y: 0)
                        
                        Text("VS")
                            .font(.system(size: 20, weight: .black))
                            .foregroundColor(.chaosOrange)
                            .tracking(2)
                        
                        Text("CHAOS")
                            .font(.system(size: 10, weight: .black))
                            .foregroundColor(.chaosGrayText)
                            .tracking(1)
                    }
                    .padding(.horizontal, 20)
                    
                    // Team B
                    VStack(spacing: 12) {
                        Text(entry.teamBName)
                            .font(.system(size: 16, weight: .black))
                            .foregroundColor(.chaosWhite)
                            .textCase(.uppercase)
                            .lineLimit(1)
                        
                        // Score
                        ZStack {
                            Circle()
                                .fill(
                                    entry.finalScoreTeamB > entry.finalScoreTeamA
                                        ? Color.chaosRed.opacity(0.2)
                                        : Color.chaosDark
                                )
                                .frame(width: 80, height: 80)
                            
                            Circle()
                                .stroke(
                                    entry.finalScoreTeamB > entry.finalScoreTeamA
                                        ? Color.chaosRed
                                        : Color.chaosGrayText.opacity(0.3),
                                    lineWidth: 3
                                )
                                .frame(width: 80, height: 80)
                            
                            Text("\(entry.finalScoreTeamB)")
                                .font(.system(size: 36, weight: .black))
                                .foregroundColor(
                                    entry.finalScoreTeamB > entry.finalScoreTeamA
                                        ? .chaosRed
                                        : .chaosWhite
                                )
                        }
                        
                        Text("Adapt: \(entry.teamBAdaptabilityScore)")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundColor(.chaosGrayText)
                    }
                    .frame(maxWidth: .infinity)
                }
                .padding(.vertical, 24)
                .background(Color.chaosDarkGray)
            }
            
            // Chaos Metrics
            VStack(spacing: 12) {
                ChaosMeterBar(
                    label: "Unpredictability",
                    value: entry.unpredictabilityLevel,
                    color: .chaosOrange,
                    icon: "exclamationmark.triangle.fill"
                )
                
                ChaosMeterBar(
                    label: "Match Stability",
                    value: entry.matchStabilityRating,
                    color: entry.matchStabilityRating > 50 ? .chaosGreen : .chaosRed,
                    icon: "gauge.with.dots.needle.bottom.50percent"
                )
                
                ChaosMeterBar(
                    label: "Entertainment",
                    value: entry.entertainmentRating,
                    color: .chaosElectric,
                    icon: "star.fill"
                )
            }
            .padding(.vertical, 16)
            .background(Color.chaosDarkGray)
            
            Divider()
                .background(Color.chaosOrange.opacity(0.3))
            
            // Match Info
            VStack(spacing: 10) {
                if !entry.locationStyle.isEmpty {
                    ChaosInfoBadge(
                        icon: "location.fill",
                        label: "Location",
                        value: entry.locationStyle,
                        color: .chaosYellow
                    )
                }
                
                if !entry.dominantChaosFactor.isEmpty {
                    ChaosInfoBadge(
                        icon: "flame.fill",
                        label: "Dominant Chaos Factor",
                        value: entry.dominantChaosFactor,
                        color: .chaosOrange
                    )
                }
                
                if !entry.chaosRulesSummary.isEmpty {
                    ChaosInfoBadge(
                        icon: "doc.text.fill",
                        label: "Chaos Rules Applied",
                        value: entry.chaosRulesSummary,
                        color: .chaosPurple
                    )
                }
            }
            .background(Color.chaosDarkGray)
            
            // Learning Footer
            if !entry.learningTakeaway.isEmpty {
                ChaosFooter(
                    text: "Takeaway: \(entry.learningTakeaway)",
                    icon: "lightbulb.fill"
                )
            }
        }
    }
}
