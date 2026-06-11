//
//  DatasourceFactory.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

enum DatasourceFactory {
    private static var apiClient: APIClient { .init() }

    static var movie: MovieDatasource { .init(apiClient: apiClient) }
    static var favorite: FavoriteDatasource { .init(coreData: .shared) }
}
