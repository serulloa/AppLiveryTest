//
//  UseCaseFactory.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

enum UseCaseFactory {
    static var fetchPopularMovies: FetchPopularMoviesUseCase {
        FetchPopularMoviesUseCaseImpl(repository: RepositoryFactory.movie)
    }
}
