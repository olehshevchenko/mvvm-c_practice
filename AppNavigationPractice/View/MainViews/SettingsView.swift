//
//  SettingsView.swift
//  AppNavigationPractice
//
//  Created by workhard on 18.01.2026.
//

import SwiftUI

struct SettingsView: View {
    var body: some View {
        
        VStack(spacing: 20) {
            Button {
               print("User press language button")
            }label: {
                Text("Language")
                    .frame(maxWidth: .infinity, minHeight: 50)
                    .tint(.black)
            }
            .overlay {
                RoundedRectangle(cornerRadius: 10).stroke(lineWidth: 1)
            }
            .padding(.horizontal, 20)
                
            Button {
               print("User press color mode button")
            }label: {
                Text("Color mode")
                    .frame(maxWidth: .infinity, minHeight: 50)
                    .tint(.black)
            }
            .overlay {
                RoundedRectangle(cornerRadius: 10).stroke(lineWidth: 1)
            }
            .padding(.horizontal, 20)
        }
    }
}

#Preview {
    SettingsView()
}
