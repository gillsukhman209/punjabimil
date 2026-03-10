//
//  PunjabiMilApp.swift
//  PunjabiMil
//
//  Created by Sukhman Singh on 3/8/26.
//

import SwiftUI

@main
struct PunjabiMilApp: App {
    @State private var appState = AppState()

    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environment(appState)
        }
    }
}
