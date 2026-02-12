//
//  MainFlowCoordinator.swift
//  AppNavigationPractice
//
//  Created by workhard on 08.01.2026.
//

import Foundation
import SwiftUI

enum MainRoute: Hashable {
    case home
    case details(dog: DogsListRowModel)
    case settings
}

final class MainFlowCoordinator: ObservableObject {
    @Published var mainPath = NavigationPath()
    
    func push(rout: MainRoute) {
        self.mainPath.append(rout)
    }
    
    func pop() {
        self.mainPath.removeLast()
    }
    
    func popToRoot() {
        self.mainPath = NavigationPath()
    }
}
