//
//  APIRequest.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 10/06/2026.
//

import Foundation

struct APIRequest {
    let path: String
    var method: HTTPMethod = .get
    var queryItems: [URLQueryItem] = []
    var headers: [String: String] = [:]
    var body: Data?
}

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = "DELETE"
}
