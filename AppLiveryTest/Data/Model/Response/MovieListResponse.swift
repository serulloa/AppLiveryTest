//
//  MovieListResponse.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

struct MovieListResponse: Decodable {
    let page: Int?
    let results: [MovieResponse]?
    let totalPages: Int?
    let totalResults: Int?

    enum CodingKeys: String, CodingKey {
        case page, results
        case totalPages = "total_pages"
        case totalResults = "total_results"
    }
}

extension MovieListResponse {
    func toDomain() -> ([Movie], Int) {
        (results?.map { $0.toDomain() } ?? [], totalPages ?? 0)
    }
}
