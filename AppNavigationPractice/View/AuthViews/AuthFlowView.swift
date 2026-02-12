//
//  AuthFlowView.swift
//  AppNavigationPractice
//
//  Created by workhard on 08.01.2026.
//

import SwiftUI

struct AuthFlowView: View {
    @EnvironmentObject var authCoordinator: AuthFlowCoordinator
    @EnvironmentObject var appCoordinator: AppCoordinator
    
    var body: some View {
        NavigationStack(path: $authCoordinator.authPath) {
            AuthLoginView(onLoginSucces: {
                appCoordinator.didLogin()
            })
                .navigationDestination(for: AuthRoute.self) { route in
                    switch route {
                    case .forgotPassword:
                        AuthForgotPassView()
                    case .login:
                        AuthLoginView(onLoginSucces: {})
                    case .registration:
                        AuthForgotPassView()
                    }
                }
        }
    }
}

#Preview {
    let authCoordinator = AuthFlowCoordinator()
    AuthFlowView().environmentObject(authCoordinator)
}

