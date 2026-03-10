//
//  MainTabView.swift
//  PunjabiMil
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0
    @State private var tabAnimationID = UUID()

    var body: some View {
        TabView(selection: $selectedTab) {
            Tab("Discover", systemImage: "flame.fill", value: 0) {
                DiscoverPlaceholderView()
            }

            Tab("Matches", systemImage: "heart.fill", value: 1) {
                MatchesPlaceholderView()
            }

            Tab("Messages", systemImage: "message.fill", value: 2) {
                MessagesPlaceholderView()
            }

            Tab("Profile", systemImage: "person.fill", value: 3) {
                ProfilePlaceholderView()
            }
        }
        .tint(PMColors.primary)
    }
}

#Preview {
    MainTabView()
        .environment(AppState())
}
