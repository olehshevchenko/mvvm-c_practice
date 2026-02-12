//
//  AuthFlowCoordinator.swift
//  AppNavigationPractice
//
//  Created by workhard on 08.01.2026.
//

import Foundation
import SwiftUI

enum AuthRoute {
    case login
    case registration
    case forgotPassword
}

final class AuthFlowCoordinator: ObservableObject {
    @Published var authPath = NavigationPath()
    
    func push(_ authRoute: AuthRoute) {
        self.authPath.append(authRoute)
    }
    
    func pop() {
        self.authPath.removeLast()
    }
    
    func popToRoot() {
        self.authPath = NavigationPath()
    }
}
