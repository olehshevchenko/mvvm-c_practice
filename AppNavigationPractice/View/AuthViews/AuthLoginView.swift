//
//  AuthLoginView.swift
//  AppNavigationPractice
//
//  Created by workhard on 08.01.2026.
//

import SwiftUI

enum LoginField {
    case username
    case password
}

struct AuthLoginView: View {
    @EnvironmentObject var coordinator: AuthFlowCoordinator
    @StateObject private var vm = UserAuthViewModel()
    @FocusState private var focusedField: LoginField?
    
    let onLoginSucces: () -> Void
    
    var body: some View {
        VStack(spacing: 20) {
            TextField("Enter username", text: $vm.username)
                .padding()
                .textInputAutocapitalization(.never)
                .submitLabel(.next)
                .focused($focusedField, equals: .username)
                .overlay {
                    RoundedRectangle(cornerRadius: 15).stroke(focusedField == .username ? .blue : .black, lineWidth: 1)
                }

            SecureField("Enter password", text: $vm.password)
                .padding()
                .textInputAutocapitalization(.never)
                .submitLabel(.done)
                .focused($focusedField, equals: .password)
                .overlay {
                    RoundedRectangle(cornerRadius: 15).stroke(focusedField == .password ? .blue : .black, lineWidth: 1)
                }
            HStack {
                Button {
                    coordinator.push(.registration)
                }label: {
                    Text("Don't have account?")
                        .font(.subheadline)
                }
                
                Spacer()
            }
            
            Button("Login") {
                vm.login { user, error in
                    if error != nil {
                        
                    }
                    else {
                        guard let uuser = user else { return }
                        self.onLoginSucces()
                    }
                }
            }
            .padding(.horizontal, 40)
            .padding(.vertical, 15)
            .tint(.white)
            .background(.blue)
            .clipShape(RoundedRectangle(cornerRadius: 15))
            
            Button("Forgot password") {
                coordinator.push(.forgotPassword)
            }
            

        }
        .padding()
        
    }
}

#Preview {
    AuthLoginView(onLoginSucces: {})
}
