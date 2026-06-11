//
//  MovieMock.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 10/06/2026.
//

import Foundation

extension Movie {
    static var mock: Movie {
        .init(
            id: UUID().uuidString,
            title: "title",
            overview: "overview",
            rating: 7.8,
            voteCount: 123,
            releaseDate: .now,
            image: URL(string: "https://placecats.com/200/300"),
            backdrop: URL(string: "https://placecats.com/600/400")
        )
    }
}
