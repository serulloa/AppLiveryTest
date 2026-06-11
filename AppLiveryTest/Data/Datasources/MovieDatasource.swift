//
//  MovieDatasource.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

import Foundation

struct MovieDatasource {
    private let apiClient: APIClient

    init(apiClient: APIClient) {
        self.apiClient = apiClient
    }

    func fetchPopularMovies(page: Int) async throws -> MovieListResponse {
        let request = APIRequest(
            path: Endpoint.moviePopular,
            queryItems: [
                .init(name: APIConstants.QueryParamKey.page, value: "\(page)")
            ]
        )

        return try await apiClient.request(request)
    }
}
