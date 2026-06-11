//
//  Favorite+Extension.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

import Foundation

extension Favorite {
    func update(with movie: Movie) {
        self.id = movie.id
        self.title = movie.title
        self.overview = movie.overview
        self.rating = movie.rating
        self.backdropURL = movie.backdrop?.absoluteString
        self.imageURL = movie.image?.absoluteString
        self.releaseDate = movie.releaseDate
        self.voteCount = Int64(movie.voteCount)
    }

    func toDomain() -> Movie {
        .init(
            id: self.id ?? "",
            title: self.title ?? "",
            overview: self.overview ?? "",
            rating: self.rating,
            voteCount: Int(self.voteCount),
            releaseDate: self.releaseDate ?? .now,
            image: URL(string: self.imageURL ?? ""),
            backdrop: URL(string: self.backdropURL ?? "")
        )
    }
}
