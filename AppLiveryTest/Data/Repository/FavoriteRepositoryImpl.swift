//
//  FavoriteRepositoryImpl.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

struct FavoriteRepositoryImpl: FavoriteRepository {
    private let datasource: FavoriteDatasource

    init(datasource: FavoriteDatasource) {
        self.datasource = datasource
    }

    func add(_ movie: Movie) async throws {
        do {
            try await datasource.addFavorite(movie)
        } catch {
            throw DomainError.generic
        }
    }

    func remove(id: String) async throws {
        do {
            try await datasource.removeFavorite(id: id)
        } catch {
            throw DomainError.generic
        }
    }

    func fetchAll() async throws -> [Movie] {
        do {
            return try await datasource.fetchAll()
        } catch {
            throw DomainError.generic
        }
    }
}
