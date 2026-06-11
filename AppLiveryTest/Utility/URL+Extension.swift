//
//  URL+Extension.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

import Foundation

extension URL {
    static func makeImageURL(for path: String, sizeComponent: String) -> URL? {
        return URL(string: APIConstants.imageBaseURL)?
            .appendingPathComponent(sizeComponent)
            .appendingPathComponent(path)
    }
}
