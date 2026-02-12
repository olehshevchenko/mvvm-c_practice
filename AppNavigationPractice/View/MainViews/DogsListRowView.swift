//
//  DogsListRowView.swift
//  AppNavigationPractice
//
//  Created by workhard on 13.01.2026.
//

import SwiftUI

struct DogsListRowView: View {
    
    let dog: DogsListRowModel
    
    var body: some View {
        HStack(spacing: 10) {
            AsyncImage(url: URL(string: dog.image)) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                case .success(let image):
                    image
                        .resizable()
                        .frame(width: 100, height: 80)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                case .failure(_):
                    Image(systemName: "dog")
                @unknown default:
                    EmptyView()
                }
            }
            
            Text(dog.dogBreed)
        }
    }
}

#Preview {
    let dogsArray: [DogsListRowModel] = load("Dogs.json") ?? []
    DogsListRowView(dog: dogsArray[5])
}
