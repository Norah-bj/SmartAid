//
//  SmartAidApp.swift
//  SmartAid
//
//  Created on 2026-01-08.
//

import SwiftUI

@main
struct SmartAidApp: App {
    @StateObject private var viewModel = EmergencyViewModel()
    
    var body: some Scene {
        WindowGroup {
            SplashView()
                .environmentObject(viewModel)
        }
    }
}
