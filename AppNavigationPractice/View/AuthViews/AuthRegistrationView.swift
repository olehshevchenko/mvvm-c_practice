//
//  AuthRegistrationView.swift
//  AppNavigationPractice
//
//  Created by workhard on 09.01.2026.
//

import SwiftUI
enum AuthRegistrationFocusedTxtField {
    case username
    case password
    case conformPass
}

struct AuthRegistrationView: View {
    @State private var username = ""
    @State private var pass = ""
    @State private var conformPass = ""
    
    @State private var isVisiblePass = false
    @State private var isVisibleConformPass = false
    
    @FocusState private var focusedField: AuthRegistrationFocusedTxtField?
    
    var body: some View {
        VStack(spacing: 20) {
            TextField("Enter your username", text: $username)
                .padding()
                .textInputAutocapitalization(.never)
                .submitLabel(.next)
                .focused($focusedField, equals: .username)
                .overlay {
                    RoundedRectangle(cornerRadius: 15).stroke(focusedField == .username ? .blue : .black, lineWidth: 1)
                }
            
            HStack {
                if !isVisiblePass {
                    SecureField("Enter password", text: $pass)
                }
                else {
                    TextField(pass, text: $pass)
                }
                 
                Spacer()
                
                Button {
                    isVisiblePass.toggle()
                }label: {
                    Image(systemName: isVisiblePass ? "eye.slash" : "eye")
                        .foregroundStyle(focusedField == .password ? .blue : .black)
                }
                    
            }
            .padding()
            .textInputAutocapitalization(.never)
            .submitLabel(.next)
            .focused($focusedField, equals: .password)
            .overlay {
                RoundedRectangle(cornerRadius: 15).stroke(focusedField == .password ? .blue : .black, lineWidth: 1)
            }
            
            HStack {
                if !isVisibleConformPass {
                    SecureField("Enter password", text: $conformPass)
                }
                else {
                    TextField(conformPass, text: $conformPass)
                }
                 
                Spacer()
                
                Button {
                    isVisibleConformPass.toggle()
                }label: {
                    Image(systemName: isVisibleConformPass ? "eye.slash" : "eye")
                        .foregroundStyle(focusedField == .conformPass ? .blue : .black)
                }
                    
            }
            .padding()
            .textInputAutocapitalization(.never)
            .submitLabel(.next)
            .focused($focusedField, equals: .conformPass)
            .overlay {
                RoundedRectangle(cornerRadius: 15).stroke(focusedField == .conformPass ? .blue : .black, lineWidth: 1)
            }
            
            Button("Registration") {
                
            }
            .padding(.horizontal, 40)
            .padding(.vertical, 20)
            .background(.blue, in: RoundedRectangle(cornerRadius: 20))
            .tint(.white)
        }
        .padding()
    }
}

#Preview {
    AuthRegistrationView()
}
