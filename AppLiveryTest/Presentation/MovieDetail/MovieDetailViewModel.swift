//
//  MovieDetailViewModel.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

import Combine
import Foundation

@MainActor
class MovieDetailViewModel: ObservableObject {
    @Published private(set) var isFavorite = false
    @Published var showAlert = false
    let movie: Movie
    private var cancellables = Set<AnyCancellable>()
    private let favoritesManager: FavoritesManager

    var releaseDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        return formatter.string(from: movie.releaseDate)
    }

    init(movie: Movie, favoritesManager: FavoritesManager) {
        self.movie = movie
        self.favoritesManager = favoritesManager

        favoritesManager.$ids.sink { [weak self] ids in
            guard let self else { return }
            self.isFavorite = ids.contains(self.movie.id)
        }
        .store(in: &cancellables)
    }
}

// MARK: - Favorites
extension MovieDetailViewModel {
    func onTapFavorite() async {
        do {
            try await favoritesManager.toggle(movie)
        } catch {
            showAlert = true
        }
    }
}
