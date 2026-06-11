//
//  APIClient.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 10/06/2026.
//

import Foundation

struct APIClient {
    private let session = URLSession.shared

    func request<Response: Decodable>(_ request: APIRequest) async throws -> Response {
        let urlRequest = try buildURLRequest(from: request)
        let data: Data
        let response: URLResponse

        do {
            (data, response) = try await session.data(for: urlRequest)
        } catch {
            throw APIError.fetchFailed
        }

        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }

        guard (200..<300).contains(httpResponse.statusCode) else {
            throw APIError.invalidStatusCode(httpResponse.statusCode)
        }

        do {
            return try JSONDecoder().decode(Response.self, from: data)
        } catch {
            throw APIError.decoding
        }
    }
}

// MARK: - URLRequest builder
private extension APIClient {
    func buildURLRequest(from request: APIRequest) throws -> URLRequest {
        guard let url = URL(string: APIConstants.baseURL),
              var components = URLComponents(
                url: url.appendingPathComponent(request.path),
                resolvingAgainstBaseURL: false
              ) else {
            throw APIError.invalidURL
        }

        if !request.queryItems.isEmpty {
            components.queryItems = request.queryItems
        }

        guard let url = components.url else {
            throw APIError.invalidURL
        }

        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = request.method.rawValue

        if let body = request.body {
            do {
                urlRequest.httpBody = try JSONEncoder().encode(body)
            } catch {
                throw APIError.encoding
            }
        }

        urlRequest.setValue(
            APIConstants.HeaderValue.applicationJson,
            forHTTPHeaderField: APIConstants.HeaderKey.accept
        )

        urlRequest.setValue(
            String(format: APIConstants.HeaderValue.bearer, Secrets.tmdbAPIKey),
            forHTTPHeaderField: APIConstants.HeaderKey.authorization
        )

        return urlRequest
    }
}
