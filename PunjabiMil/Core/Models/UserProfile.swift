//
//  UserProfile.swift
//  PunjabiMil
//

import Foundation

// TODO: Full model will be built in a later step
struct UserProfile {
    let id: String
    var name: String
    var dateOfBirth: Date
    var gender: String
    var interestedIn: String
    var religion: String
    var region: String
    var photos: [String]
    var prompts: [String: String]
    var intent: UserIntent
}

enum UserIntent: String {
    case dating
    case friends
    case both
}
