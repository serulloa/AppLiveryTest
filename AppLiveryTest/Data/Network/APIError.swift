//
//  APIError.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 10/06/2026.
//

enum APIError: Error {
    case invalidURL
    case invalidResponse
    case fetchFailed
    case invalidStatusCode(Int)
    case decoding
    case encoding
}
