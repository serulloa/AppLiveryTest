//
//  MovieListViewModel.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 09/06/2026.
//

import Combine

class MovieListViewModel: ObservableObject {
    @Published private(set) var movies: [Movie] = []
    @Published private(set) var state = State.loading
    @Published var showAlert = false

    private let fetchPopularMoviesUseCase: FetchPopularMoviesUseCase

    init(fetchPopularMoviesUseCase: FetchPopularMoviesUseCase) {
        self.fetchPopularMoviesUseCase = fetchPopularMoviesUseCase
    }

    @MainActor
    func load() async {
        state = .loading

        do {
            movies = try await fetchPopularMoviesUseCase.execute(page: 1)
        } catch {
            showAlert = true
        }

        state = movies.isEmpty ? .noData : .loaded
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
