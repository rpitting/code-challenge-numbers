//
//  codechallengeApp.swift
//  codechallenge
//  
//  Created by Reiner Pittinger on 17.12.25
//  Copyright © 2025 digital wave. All rights reserved.

import SwiftUI

@main
struct codechallengeApp: App {

    static let logSubsystem = "de.digital-wave.codechallenge"

    var body: some Scene {
        WindowGroup {
            NavigationStack {
                ContentView(model: ContentViewModel(factory: .default(), parser: DefaultNumberParser()))
            }
        }
    }
}
