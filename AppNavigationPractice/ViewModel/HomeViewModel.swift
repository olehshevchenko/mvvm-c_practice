//
//  HomeViewModel.swift
//  AppNavigationPractice
//
//  Created by workhard on 13.01.2026.
//

import Foundation

final class HomeViewModel: ObservableObject {
    @Published var dogsArray: [DogsListRowModel] = load("Dogs.json") ?? []
    @Published var dog: DogsListRowModel?
    
    func loadDog(id: UUID){
        let dog = dogsArray.first { $0.id == id }
        self.dog = dog
    }
}
