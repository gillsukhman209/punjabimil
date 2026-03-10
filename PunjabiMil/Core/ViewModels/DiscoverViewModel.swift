//
//  DiscoverViewModel.swift
//  PunjabiMil
//

import SwiftUI

// TODO: Full view model will be built in a later step
@Observable
class DiscoverViewModel {
    var profiles: [UserProfile] = []
    var currentMode: DiscoverMode = .date

    enum DiscoverMode {
        case date
        case friends
    }
}
