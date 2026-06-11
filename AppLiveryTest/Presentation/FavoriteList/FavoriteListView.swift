//
//  FavoriteListView.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

import SwiftUI

struct FavoriteListView: View {
    @EnvironmentObject private var nav: NavigationModel
    @StateObject private var viewModel: FavoriteListViewModel

    init(viewModel: FavoriteListViewModel) {
        self._viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        VStack {
            Button {
                nav.back()
            } label: {
                HStack {
                    Image(systemName: "chevron.left")
                    Text("common.back")
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding([.horizontal, .top])

            List(viewModel.favorites) { movie in
                MovieCard(movie: movie, isFavorite: true) {
                    Task { await viewModel.onTapFavorite(movie) }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .contentShape(.rect)
                .buttonStyle(.plain)
                .padding(.vertical)
            }
        }
    }
}

#Preview {
    FavoriteListView(viewModel: .init(favoritesManager: FavoritesManager(repository: FavoritesRepositoryMock())))
        .environmentObject(NavigationModel())
}
