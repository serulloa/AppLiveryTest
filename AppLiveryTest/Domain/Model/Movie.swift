//
//  Movie.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 10/06/2026.
//

import Foundation

struct Movie: Identifiable {
    let id: String
    let title: String
    let overview: String
    let rating: Double
    let voteCount: Int
    let releaseDate: Date

    let image: URL?
    let backdrop: URL?
}
