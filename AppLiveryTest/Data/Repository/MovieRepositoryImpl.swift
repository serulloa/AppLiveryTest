//
//  MovieRepositoryImpl.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

struct MovieRepositoryImpl: MovieRepository {
    private let datasource: MovieDatasource

    init(datasource: MovieDatasource) {
        self.datasource = datasource
    }

    func fetchPopularMovies(page: Int) async throws -> ([Movie], Int) {
        do {
            let response = try await datasource.fetchPopularMovies(page: page)
            return response.toDomain()
        } catch {
            // I would make some mapping to domain errors, but for the sake of this test it remains like this
            throw DomainError.generic
        }
    }
}
