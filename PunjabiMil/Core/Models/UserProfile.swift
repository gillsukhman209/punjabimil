//
//  UserProfile.swift
//  PunjabiMil
//

import SwiftUI

struct UserProfile: Identifiable, Equatable {
    let id: String
    var name: String
    var age: Int
    var gender: String
    var religion: String
    var region: String
    var city: String
    var bio: String
    var prompts: [(question: String, answer: String)]
    var intent: UserIntent
    var isVerified: Bool
    var isOnline: Bool
    var distance: Int // in km
    var gradientColors: [Color] // for avatar placeholder

    static func == (lhs: UserProfile, rhs: UserProfile) -> Bool {
        lhs.id == rhs.id
    }
}

enum UserIntent: String {
    case dating
    case friends
    case both
}
