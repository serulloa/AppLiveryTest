//
//  MovieListViewModel.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 09/06/2026.
//

import Combine
import Foundation

@MainActor
class MovieListViewModel: ObservableObject {
    @Published private(set) var filteredMovies: [Movie] = []
    @Published private(set) var state = State.loading
    @Published private(set) var favoriteIds: Set<String> = []
    @Published var showAlert = false
    @Published var showFavoriteAlert = false
    private var currentPage = 1
    private var totalPages = 0
    private var cancellables = Set<AnyCancellable>()
    private let fetchPopularMoviesUseCase: FetchPopularMoviesUseCase
    private let favoritesManager: FavoritesManager

    @Published var query = "" {
        didSet {
            filterMovies()
        }
    }

    var shouldShowLoadMore: Bool {
        hasMorePages && query.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    private var movies: [Movie] = [] {
        didSet {
            filterMovies()
        }
    }

    private var hasMorePages: Bool {
        currentPage < totalPages
    }

    init(fetchPopularMoviesUseCase: FetchPopularMoviesUseCase, favoritesManager: FavoritesManager) {
        self.fetchPopularMoviesUseCase = fetchPopularMoviesUseCase
        self.favoritesManager = favoritesManager

        favoritesManager.$ids.sink { [weak self] ids in
            self?.favoriteIds = ids
        }
        .store(in: &cancellables)
    }

    func load() async {
        state = .loading
        movies = await getMovies()
        state = movies.isEmpty ? .noData : .loaded
    }

    func loadMore() async {
        currentPage += 1
        movies += await getMovies()
    }
}

// MARK: - Favorites
extension MovieListViewModel {
    func toggleFavorite(movie: Movie) async {
        do {
            try await favoritesManager.toggle(movie)
        } catch {
            showFavoriteAlert = true
        }
    }

    func isFavorite(_ movie: Movie) -> Bool {
        favoritesManager.ids.contains(movie.id)
    }
}

// MARK: - Private
private extension MovieListViewModel {
    func getMovies() async -> [Movie] {
        do {
            let result = try await fetchPopularMoviesUseCase.execute(page: currentPage)
            totalPages = result.1
            return result.0

        } catch {
            showAlert = true
            return []
        }
    }

    func filterMovies() {
        let queryTrimmed = query.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)

        if queryTrimmed.isEmpty {
            filteredMovies = movies
        } else {
            filteredMovies = movies.filter { $0.title.lowercased().contains(queryTrimmed) }
        }
    }
}

// MARK: - State
extension MovieListViewModel {
    enum State {
        case loading
        case loaded
        case noData
    }
}
