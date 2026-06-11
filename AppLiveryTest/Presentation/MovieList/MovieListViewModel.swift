//
//  MovieListViewModel.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 09/06/2026.
//

import Combine
import Foundation

class MovieListViewModel: ObservableObject {
    @Published private(set) var filteredMovies: [Movie] = []
    @Published private(set) var state = State.loading
    @Published var showAlert = false
    private var currentPage = 1
    private var totalPages = 0
    private let fetchPopularMoviesUseCase: FetchPopularMoviesUseCase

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

    init(fetchPopularMoviesUseCase: FetchPopularMoviesUseCase) {
        self.fetchPopularMoviesUseCase = fetchPopularMoviesUseCase
    }

    @MainActor
    func load() async {
        state = .loading
        movies = await getMovies(page: currentPage)
        state = movies.isEmpty ? .noData : .loaded
    }

    @MainActor
    func loadMore() async {
        currentPage += 1
        movies += await getMovies(page: currentPage)
    }
}

// MARK: - Private
private extension MovieListViewModel {
    @MainActor
    func getMovies(page: Int) async -> [Movie] {
        do {
            let result = try await fetchPopularMoviesUseCase.execute(page: currentPage)
            totalPages = result.1
            return result.0

        } catch {
            showAlert = true
            return []
        }
    }

    @MainActor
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
