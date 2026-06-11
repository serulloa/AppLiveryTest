//
//  FavoriteRepositoryMock.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

@testable import AppLiveryTest

class FavoriteRepositoryMock: FavoriteRepository {
    var _add: (Movie) async throws -> Void
    var _remove: (String) async throws -> Void
    var _fetchAll: () async throws -> [Movie]

    var addCount = 0
    var removeCount = 0
    var fetchAllCount = 0


    init(
        _add: @escaping (Movie) async throws -> Void,
        _remove: @escaping (String) async throws -> Void,
        _fetchAll: @escaping () async throws -> [Movie]
    ) {
        self._add = _add
        self._remove = _remove
        self._fetchAll = _fetchAll
    }


    func add(_ movie: AppLiveryTest.Movie) async throws {
        defer { addCount += 1 }
        try await _add(movie)
    }
    
    func remove(id: String) async throws {
        defer { removeCount += 1 }
        try await _remove(id)
    }
    
    func fetchAll() async throws -> [AppLiveryTest.Movie] {
        defer { fetchAllCount += 1 }
        return try await _fetchAll()
    }
}

extension FavoriteRepositoryMock {
    static var mock: FavoriteRepositoryMock {
        .init { _ in
            return
        } _remove: { _ in
            return
        } _fetchAll: {
            return []
        }
    }
}
