//
//  AppState.swift
//  PunjabiMil
//

import SwiftUI

// MARK: - Global Config

let PAYWALL_ACTIVE = false

// MARK: - Auth State

enum AuthState: Equatable {
    case unauthenticated
    case authenticated
}

// MARK: - App State

@Observable
class AppState {
    var authState: AuthState = .unauthenticated
    var currentUserId: String?
    var hasCompletedOnboarding: Bool = false

    func signIn(userId: String) {
        currentUserId = userId
        withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
            authState = .authenticated
        }
    }

    func signOut() {
        currentUserId = nil
        withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
            authState = .unauthenticated
        }
    }
}
