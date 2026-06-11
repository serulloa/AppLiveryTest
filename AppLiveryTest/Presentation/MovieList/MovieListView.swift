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
            .task {
                await viewModel.load()
            }
            .alert("common.error.title", isPresented: $viewModel.showAlert) {
                Button("common.error.button") {
                    Task { await viewModel.load() }
                }

                Button("common.cancel") {}
            }
    }

    @ViewBuilder private var content: some View {
        switch viewModel.state {
        case .loading:
            ProgressView()
        case .loaded:
            List(viewModel.movies) { movie in
                Button {
                    nav.showDetail(for: movie.id)
                } label: {
                    MovieCard(movie: movie)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
        case .noData:
            VStack {
                Text("common.error.title")
                Button("common.error.button") {
                    Task { await viewModel.load() }
                }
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
    MovieListView(viewModel: .init(fetchPopularMoviesUseCase: FetchPopularMoviewUseCaseMock()))
        .environmentObject(NavigationModel())
}
