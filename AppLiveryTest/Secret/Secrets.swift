//
//  Secrets.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 10/06/2026.
//

import Foundation

enum Secrets {
    static var tmdbAPIKey: String {
        guard let key = Bundle.main.object(forInfoDictionaryKey: "TMDBAPIKey") as? String, !key.isEmpty else {
            fatalError("TMDB_API_KEY missing. Add a Secrets.xcconfig file to project")
        }

        return key
    }
}
