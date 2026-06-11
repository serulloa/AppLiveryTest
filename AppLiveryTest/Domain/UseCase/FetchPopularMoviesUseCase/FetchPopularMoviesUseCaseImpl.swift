//
//  FetchPopularMoviesUseCaseImpl.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

struct FetchPopularMoviesUseCaseImpl: FetchPopularMoviesUseCase {
    private let repository: MovieRepository

    init(repository: MovieRepository) {
        self.repository = repository
    }

    func execute(page: Int) async throws -> ([Movie], Int) {
        try await repository.fetchPopularMovies(page: page)
    }
}
