//
//  AppCoordinator.swift
//  AppNavigationPractice
//
//  Created by workhard on 08.01.2026.
//

import Foundation

enum AppFlow {
    case splash
    case auth
    case main
}

final class AppCoordinator: ObservableObject {
    @Published var flow: AppFlow = .auth
    
    func didLogin() {
        self.flow = .main
    }
    
    func didLogout() {
        self.flow = .auth
    }
    
   
}
