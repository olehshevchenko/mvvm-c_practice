//
//  LoaderData.swift
//  AppNavigationPractice
//
//  Created by workhard on 18.01.2026.
//

import Foundation

func load<T: Decodable>(_ filename: String) -> T? {
    let data: Data
    guard let file = Bundle.main.url(forResource: filename, withExtension: nil) else {
        print("Log: Couldn't find \(filename) in main bundle.")
        return nil
    }


    do {
        data = try Data(contentsOf: file)
    } catch {
        print("Log: Couldn't load \(filename) from main bundle:\n\(error)")
        return nil
    }


    do {
        let decoder = JSONDecoder()
        return try decoder.decode(T.self, from: data)
    } catch {
        print("Log Couldn't parse \(filename) as \(T.self):\n\(error)")
        return nil
    }
}


