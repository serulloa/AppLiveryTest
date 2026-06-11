//
//  FavoritesManager.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

import Combine

@MainActor
class FavoritesManager: ObservableObject {
    @Published private(set) var isLoaded = false
    @Published private(set) var ids: Set<String> = []
    @Published private(set) var favorites: [Movie] = [] {
        didSet {
            ids = Set(favorites.map(\.id))
        }
    }

    private var pendingIds = Set<String>()
    private let repository: FavoriteRepository

    init(repository: FavoriteRepository) {
        self.repository = repository

        Task {
            await load()
            isLoaded = true
        }
    }

    func toggle(_ movie: Movie) async throws {
        guard !pendingIds.contains(movie.id) else { return }
        pendingIds.insert(movie.id)
        defer { pendingIds.remove(movie.id) }

        if ids.contains(movie.id) {
            try await repository.remove(id: movie.id)
            favorites.removeAll { $0.id == movie.id }
        } else {
            try await repository.add(movie)
            favorites.append(movie)
        }
    }
}

// MARK: - Private
private extension FavoritesManager {
    func load() async {
        favorites = (try? await repository.fetchAll()) ?? []
    }
}
