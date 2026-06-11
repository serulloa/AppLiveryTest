//
//  ViewModelFactory.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 10/06/2026.
//

enum ViewModelFactory {
    static var movieList: MovieListViewModel {
        .init(
            fetchPopularMoviesUseCase: UseCaseFactory.fetchPopularMovies,
            favoritesManager: ManagerFactory.favorites
        )
    }

    static func movieDetail(movie: Movie) -> MovieDetailViewModel {
        .init(
            movie: movie,
            favoritesManager: ManagerFactory.favorites
        )
    }

    static var favoriteList: FavoriteListViewModel {
        .init(favoritesManager: ManagerFactory.favorites)
    }
}
