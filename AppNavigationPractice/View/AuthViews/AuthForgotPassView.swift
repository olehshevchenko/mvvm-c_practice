//
//  AuthForgotPassView.swift
//  AppNavigationPractice
//
//  Created by workhard on 08.01.2026.
//

import SwiftUI

struct AuthForgotPassView: View {
    @State private var forgottenUsername = ""
    @State private var isDone: Bool = false
    @FocusState private var focus: Bool
    
    let authService = AuthService()
    
    var body: some View {
        
        VStack {
            if isDone == false {
                TextField("Enter the nickname of the forgotten account", text: $forgottenUsername)
                    .textInputAutocapitalization(.never)
                    .submitLabel(.done)
                    .focused($focus)
                    .onSubmit {
                        self.authService.forgotPass()
                        self.isDone.toggle()
                    }
            }
            else {
                Text("This is demo app")
                Text("Success restore password for \(forgottenUsername)")
                Text("Lets go back and press another buttons")
            }
        }
        .onTapGesture {
            focus = false
        }
    }
}

#Preview {
    AuthForgotPassView()
}
