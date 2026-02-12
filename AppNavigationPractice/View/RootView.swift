//
//  RootView.swift
//  AppNavigationPractice
//
//  Created by workhard on 08.01.2026.
//

import SwiftUI

struct RootView: View {
    @EnvironmentObject var coordinator: AppCoordinator
    
    @StateObject private var authCoordinator = AuthFlowCoordinator()
    @StateObject private var mainCoordinator = MainFlowCoordinator()
    
    var body: some View {
        switch coordinator.flow {
        case .auth:
            AuthFlowView()
                .environmentObject(authCoordinator)
        case .splash:
            Text("splash screen")
        case .main:
            MainFlowView().environmentObject(mainCoordinator)
        }
    }
}

#Preview {
    let coordinator = AppCoordinator()
    coordinator.flow = .main
    return RootView().environmentObject(coordinator)
}
