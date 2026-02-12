//
//  DogsListRowModel.swift
//  AppNavigationPractice
//
//  Created by workhard on 13.01.2026.
//

import Foundation

struct DogsListRowModel: Codable, Identifiable, Equatable, Hashable {
    let id: UUID
    let dogBreed: String
    let description: String
    let image: String
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = UUID()
        self.dogBreed = try container.decode(String.self, forKey: .dogBreed)
        self.description = try container.decode(String.self, forKey: .description)
        self.image = try container.decode(String.self, forKey: .image)
    }
}
