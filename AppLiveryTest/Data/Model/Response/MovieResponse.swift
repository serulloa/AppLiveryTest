//
//  MovieResponse.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

import Foundation

struct MovieResponse: Decodable {
    let id: Int?
    let title: String?
    let originalTitle: String?
    let originalLanguage: String?
    let overview: String?
    let genreIDs: [Int]?
    let posterPath: String?
    let backdropPath: String?
    let releaseDate: String?
    let popularity: Double?
    let voteAverage: Double?
    let voteCount: Int?
    let adult: Bool?
    let video: Bool?

    enum CodingKeys: String, CodingKey {
        case id, title, overview, popularity, adult, video
        case originalTitle = "original_title"
        case originalLanguage = "original_language"
        case genreIDs = "genre_ids"
        case posterPath = "poster_path"
        case backdropPath = "backdrop_path"
        case releaseDate = "release_date"
        case voteAverage = "vote_average"
        case voteCount = "vote_count"
    }
}

extension MovieResponse {
    func toDomain() -> Movie {
        .init(
            id: "\(id ?? 0)",
            title: title ?? "",
            overview: overview ?? "",
            rating: voteAverage ?? 0,
            voteCount: voteCount ?? 0,
            releaseDate: Date.dateFromAPI(string: releaseDate ?? "") ?? .now,
            image: URL.makeImageURL(for: posterPath ?? "", sizeComponent: APIConstants.posterSize),
            backdrop: URL.makeImageURL(for: backdropPath ?? "", sizeComponent: APIConstants.backdropSize)
        )
    }
}
