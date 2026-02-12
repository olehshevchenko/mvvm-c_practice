//
//  UserAuthViewModel.swift
//  AppNavigationPractice
//
//  Created by workhard on 08.01.2026.
//

import Foundation
import SwiftUICore

final class UserAuthViewModel: ObservableObject {
    @Published var username: String = ""
    @Published var password: String = ""
    
    private let authService = AuthService()
    
    func login(complition: @escaping (UserAuthModel?, Error?) -> Void) {
        self.authService.login(username: username, password: password) { result in
            switch result {
            case .success(let user):
                complition(user, nil)
            case .failure(let error):
                complition(nil, error)
            }
        }
    }
    
    func logout() {
        self.authService.logout() {}
    }
}
