//
//  FavoriteListViewModel.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

import Combine

@MainActor
class FavoriteListViewModel: ObservableObject {
    @Published private(set) var favorites: [Movie] = []
    @Published private(set) var state = State.loading
    @Published var showAlert = false
    private var cancellables = Set<AnyCancellable>()
    private let favoritesManager: FavoritesManager

    init(favoritesManager: FavoritesManager) {
        self.favoritesManager = favoritesManager

        Publishers.CombineLatest(favoritesManager.$favorites, favoritesManager.$isLoaded)
            .sink { [weak self] favorites, isLoaded in
                self?.update(favorites: favorites, isLoaded: isLoaded)
            }
            .store(in: &cancellables)
    }
}

// MARK: - Actions
extension FavoriteListViewModel {
    func onTapFavorite(_ movie: Movie) async {
        do {
            try await favoritesManager.toggle(movie)
        } catch {
            showAlert = true
        }
    }
}

// MARK: - Private
private extension FavoriteListViewModel {
    func update(favorites: [Movie], isLoaded: Bool) {
        self.favorites = favorites

        guard isLoaded else { return }

        if self.favorites.isEmpty {
            state = .empty
        } else {
            state = .loaded
        }
    }
}

// MARK: - State
extension FavoriteListViewModel {
    enum State {
        case loading
        case loaded
        case empty
    }
}
