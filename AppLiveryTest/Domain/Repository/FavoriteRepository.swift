//
//  FavoriteRepository.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

protocol FavoriteRepository {
    func add(_ movie: Movie) async throws
    func remove(id: String) async throws
    func fetchAll() async throws -> [Movie]
}

// MARK: - Preview
struct FavoritesRepositoryMock: FavoriteRepository {
    func add(_ movie: Movie) async throws {}

    func remove(id: String) async throws {}

    func fetchAll() async throws -> [Movie] {
        [.mock, .mock, .mock]
    }
}
