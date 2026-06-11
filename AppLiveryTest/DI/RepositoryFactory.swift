//
//  RepositoryFactory.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

enum RepositoryFactory {
    static var movie: MovieRepository { MovieRepositoryImpl(datasource: DatasourceFactory.movie) }
    static var favorite: FavoriteRepository { FavoriteRepositoryImpl(datasource: DatasourceFactory.favorite) }
}
