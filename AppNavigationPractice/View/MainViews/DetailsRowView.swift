//
//  DetailsRowView.swift
//  AppNavigationPractice
//
//  Created by workhard on 18.01.2026.
//

import SwiftUI

struct DetailsRowView: View {
    var dog: DogsListRowModel
    
    var body: some View {
        VStack {
            AsyncImage(url: URL(string: dog.image)) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFit()
                case .empty:
                    ProgressView()
                case .failure(_):
                    Image(systemName: "dog")
                @unknown default:
                    EmptyView()
                }
            }
            
            Text(dog.dogBreed)
                .font(.headline)
                .fontWeight(.bold)
            
            Divider()
            
            Text(dog.description)
            
            Spacer()
        }
    }
}

#Preview {
    let dogs: [DogsListRowModel] = load("Dogs.json") ?? []
    
    DetailsRowView(dog: dogs[5])
}
