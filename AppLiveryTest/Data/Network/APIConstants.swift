//
//  APIConstants.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 10/06/2026.
//

enum APIConstants {
    static let baseURL = "https://api.themoviedb.org/3"
}

// MARK: - Headers
extension APIConstants {
    enum HeaderKey {
        static let authorization = "Authorization"
        static let accept = "accept"
    }

    enum HeaderValue {
        static let applicationJson = "application/json"
        static let bearer = "Bearer %@"
    }
}

// MARK: - Images
extension APIConstants {
    static let imageBaseURL = "https://image.tmdb.org/t/p"
    static let posterSize = "w154"
    static let backdropSize = "w1280"
}

// MARK: - Query Params
extension APIConstants {
    enum QueryParamKey {
        static let page = "page"
    }
}
