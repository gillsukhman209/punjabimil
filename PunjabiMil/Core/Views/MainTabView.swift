//
//  MainTabView.swift
//  PunjabiMil
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            Tab("Discover", systemImage: "flame.fill", value: 0) {
                DiscoverView()
            }

            Tab("Matches", systemImage: "heart.fill", value: 1) {
                MatchesView()
            }

            Tab("Messages", systemImage: "message.fill", value: 2) {
                MessagesView()
            }

            Tab("Profile", systemImage: "person.fill", value: 3) {
                ProfileView()
            }
        }
        .tint(PMColors.primary)
    }
}

#Preview {
    MainTabView()
        .environment(AppState())
}
