//
//  PunjabiMilApp.swift
//  PunjabiMil
//
//  Created by Sukhman Singh on 3/8/26.
//

import SwiftUI

// TODO: Configure Firebase when GoogleService-Info.plist is added
// import FirebaseCore

@main
struct PunjabiMilApp: App {
    @State private var appState = AppState()

    var body: some Scene {
        WindowGroup {
            Group {
                switch appState.authState {
                case .unauthenticated:
                    OnboardingPlaceholderView()
                        .transition(.move(edge: .leading).combined(with: .opacity))

                case .authenticated:
                    MainTabView()
                        .transition(.move(edge: .trailing).combined(with: .opacity))
                }
            }
            .environment(appState)
            .animation(.spring(response: 0.5, dampingFraction: 0.8), value: appState.authState)
        }
    }
}
