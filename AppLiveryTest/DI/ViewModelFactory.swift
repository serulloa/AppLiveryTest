//
//  ViewModelFactory.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 10/06/2026.
//

enum ViewModelFactory {
    static var movieList: MovieListViewModel { .init(fetchPopularMoviesUseCase: UseCaseFactory.fetchPopularMovies) }
}
