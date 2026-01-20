import SwiftUI

struct ContentView: View {

    // MARK: - Managers
    @StateObject private var ruleManager = ChaosRuleManager()
    @StateObject private var teamManager = ChaosTeamAdaptabilityManager()
    @StateObject private var modeManager = ChaosModeManager()
    @StateObject private var matchManager = ChaosMatchManager()

    var body: some View {
        TabView {

            // Tab 1 – Rule Designer
            ChaosRuleListView()
                .environmentObject(ruleManager)
                .tabItem {
                    Label("Rules", systemImage: "wand.and.stars")
                }

            // Tab 2 – Team Adaptability
            ChaosTeamAdaptabilityListView()
                .environmentObject(teamManager)
                .tabItem {
                    Label("Teams", systemImage: "shield.lefthalf.filled")
                }

            // Tab 3 – Mode Creator
            ChaosModeListView()
                .environmentObject(modeManager)
                .tabItem {
                    Label("Modes", systemImage: "sparkles.rectangle.stack")
                }

            // Tab 4 – VS Chaos Match
            ChaosMatchListView()
                .environmentObject(matchManager)
                .tabItem {
                    Label("VS", systemImage: "bolt.fill")
                }
        }
        .preferredColorScheme(.dark)
    }
}
