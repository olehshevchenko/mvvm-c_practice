//
//  AppNavigationPracticeApp.swift
//  AppNavigationPractice
//
//  Created by workhard on 08.01.2026.
//

import SwiftUI

@main
struct AppNavigationPracticeApp: App {
    @StateObject private var coordinator = AppCoordinator()
    
    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(coordinator)
        }
    }
}
