//
//  MainFlowView.swift
//  AppNavigationPractice
//
//  Created by workhard on 18.01.2026.
//

import SwiftUI

struct MainFlowView: View {
    @EnvironmentObject var mainCoordinator: MainFlowCoordinator
    var body: some View {
        NavigationStack(path: $mainCoordinator.mainPath) {
            HomeView()
            .navigationDestination(for: MainRoute.self) { rout in
                switch rout {
                case .home:
                    HomeView()
                case .settings:
                    SettingsView()
                case .details(let dog):
                    DetailsRowView(dog: dog)
                }
            }
        }
    }
}

#Preview {
    let mainCoordinator = MainFlowCoordinator()
    MainFlowView().environmentObject(mainCoordinator)
}
