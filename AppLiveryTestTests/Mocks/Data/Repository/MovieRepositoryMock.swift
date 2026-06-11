//
//  MovieRepositoryMock.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

@testable import AppLiveryTest

class MovieRepositoryMock: MovieRepository {
    var _fetchPopularMovies: (Int) async throws -> ([Movie], Int)
    var fetchPopularMoviesCount = 0

    init(_fetchPopularMovies: @escaping (Int) -> ([Movie], Int)) {
        self._fetchPopularMovies = _fetchPopularMovies
    }

    func fetchPopularMovies(page: Int) async throws -> ([Movie], Int) {
        defer { fetchPopularMoviesCount += 1 }
        return try await _fetchPopularMovies(page)
    }
}

extension MovieRepositoryMock {
    static var mock: MovieRepositoryMock {
        .init { _ in
            return ([], 0)
        }
    }
}
