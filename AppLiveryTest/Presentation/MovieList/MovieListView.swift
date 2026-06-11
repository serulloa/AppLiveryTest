//
//  MovieListView.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 09/06/2026.
//

import SwiftUI

struct MovieListView: View {
    @EnvironmentObject private var nav: NavigationModel
    @StateObject private var viewModel: MovieListViewModel

    init(viewModel: MovieListViewModel) {
        self._viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        content
            .task { await viewModel.load() }
            .alert("common.error.title", isPresented: $viewModel.showAlert) {
                Button("common.error.button") {
                    Task { await viewModel.load() }
                }

                Button("common.cancel") {}
            }
            .alert("common.error.title", isPresented: $viewModel.showFavoriteAlert) {
                Button("common.cancel") {}
            }
    }
}

// MARK: - Views
private extension MovieListView {
    @ViewBuilder private var content: some View {
        VStack {
            HStack {
                TextField("common.filterByTitle", text: $viewModel.query)

                Button {
                    nav.showFavoriteList()
                } label: {
                    Text("common.favorites")
                }
            }
            .padding([.horizontal, .top])

            Group {
                switch viewModel.state {
                case .loading:
                    ProgressView()
                case .loaded:
                    list
                case .noData:
                    empty
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }

    @ViewBuilder private var list: some View {
        if !viewModel.filteredMovies.isEmpty {
            List {
                ForEach(viewModel.filteredMovies) { movie in
                    Button {
                        nav.showDetail(for: movie)
                    } label: {
                        MovieCard(movie: movie, isFavorite: viewModel.isFavorite(movie)) {
                            Task { await viewModel.toggleFavorite(movie: movie) }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .contentShape(.rect)
                    }
                    .buttonStyle(.plain)
                    .padding(.vertical)
                }

                if viewModel.shouldShowLoadMore {
                    Text("common.loadMore")
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .center)
                        .foregroundStyle(.tertiary)
                        .task {
                            await viewModel.loadMore()
                        }
                }
            }
        } else {
            Text("common.noResults")
                .foregroundStyle(.tertiary)
        }
    }

    private var empty: some View {
        VStack {
            Text("common.error.title")
            Button("common.error.button") {
                Task { await viewModel.load() }
            }
        }
    }
}

// MARK: - Constants
private extension MovieListView {
    enum Constants {
        static let filmSystemName = "film"
        static let imageSize: CGSize = .init(width: 120, height: 180)
    }
}

// MARK: - Preview
#Preview {
    MovieListView(viewModel: .init(
        fetchPopularMoviesUseCase: FetchPopularMoviewUseCaseMock(),
        favoritesManager: FavoritesManager(repository: FavoritesRepositoryMock()))
    )
    .environmentObject(NavigationModel())
}
