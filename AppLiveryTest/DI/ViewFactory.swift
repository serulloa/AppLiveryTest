//
//  ViewFactory.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 10/06/2026.
//

import SwiftUI

enum ViewFactory {
    @ViewBuilder
    static func make(for route: Route) -> some View {
        switch route {
        case .list:
            MovieListView(viewModel: ViewModelFactory.movieList)
        case let .detail(movie):
            MovieDetailView(viewModel: ViewModelFactory.movieDetail(movie: movie))
        case .favorites:
            FavoriteListView(viewModel: ViewModelFactory.favoriteList)
        }
    }
}
