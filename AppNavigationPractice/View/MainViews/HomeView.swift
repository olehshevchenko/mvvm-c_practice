//
//  HomeView.swift
//  AppNavigationPractice
//
//  Created by workhard on 13.01.2026.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var vm = HomeViewModel()
    @EnvironmentObject var mainCoordinator: MainFlowCoordinator
    
    var body: some View {
        VStack(spacing: 10) {
            HStack {
                Spacer ()
                
                Button {
                    mainCoordinator.push(rout: .settings)
                }label: {
                    Image(systemName: "gear")
                }
            }
            .padding(.horizontal, 20)
            .tint(.black)
            List {
                ForEach(vm.dogsArray) { dog in
                    Button {
                        mainCoordinator.push(rout: .details(dog: dog))
                    }label: {
                        DogsListRowView(dog: dog)
                            .listRowSeparator(.hidden)
                            .tint(.black)
                    }
                }
            }
            .scrollContentBackground(.hidden)
        }
    }
}

#Preview {
    HomeView()
}
