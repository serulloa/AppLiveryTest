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
        List(viewModel.movies) { movie in
            Button {
                nav.showDetail(for: movie.id)
            } label: {
                MovieCard(movie: movie)
                    .frame(maxWidth: .infinity, alignment: .leading)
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
    MovieListView(viewModel: .init())
        .environmentObject(NavigationModel())
}
