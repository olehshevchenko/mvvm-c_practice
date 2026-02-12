//
//  AuthService.swift
//  AppNavigationPractice
//
//  Created by workhard on 08.01.2026.
//

import Foundation

final class AuthService {
    func forgotPass() {
        print("success")
    }
    
    func login(username: String, password: String, complition: @escaping (Result<UserAuthModel, any Error>) -> Void) {
        let user = UserAuthModel(username: username, password: password)
        complition(.success(user))
    }
    
    func logout(complition: @escaping () -> Void) {
        print("remove auth token, cookies, etc")
        complition()
    }
    
    func register(username: String, password: String, complition: @escaping (Result<UserAuthModel, any Error>) -> Void) {
        print("your registration was successful")
    }
    
    
}
