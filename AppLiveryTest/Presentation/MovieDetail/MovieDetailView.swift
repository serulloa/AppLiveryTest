//
//  MovieDetailView.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

import SwiftUI

struct MovieDetailView: View {
    @EnvironmentObject private var nav: NavigationModel
    @StateObject private var viewModel: MovieDetailViewModel

    init(viewModel: MovieDetailViewModel) {
        self._viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        ScrollView(.vertical) {
            LazyVStack {
                VStack(alignment: .leading) {
                    HStack {
                        Button {
                            nav.back()
                        } label: {
                            HStack {
                                Image(systemName: "chevron.left")
                                Text("common.back")
                            }
                        }

                        Spacer()

                        Button {
                            Task { await viewModel.onTapFavorite() }
                        } label: {
                            Image(systemName: viewModel.isFavorite ? "heart.fill" : "heart")
                                .imageScale(.large)
                                .foregroundStyle(viewModel.isFavorite ? .red : .primary)
                        }
                    }

                    HStack(alignment: .bottom) {
                        MoviePoster(image: viewModel.movie.image)

                        VStack(alignment: .leading) {
                            Text(viewModel.movie.title)
                                .font(.largeTitle)
                                .bold()
                                .frame(maxWidth: .infinity, alignment: .leading)

                            HStack(alignment: .top, spacing: .zero) {
                                Text(String(format: "%0.1f", viewModel.movie.rating))

                                Image(systemName: "star.fill")
                                    .imageScale(.small)

                                Text("(\(viewModel.movie.voteCount))")
                                    .foregroundStyle(.gray)
                                    .padding(.leading, 4)
                            }
                            .font(.subheadline)
                            .foregroundStyle(.yellow)
                        }
                    }
                }
                .padding()
                .background(
                    AsyncImage(url: viewModel.movie.backdrop) { image in
                        image
                            .resizable()
                            .scaledToFill()
                            .blur(radius: 10)
                            .overlay {
                                Color.black.opacity(0.5)
                            }
                    } placeholder: {}
                )
                .clipped()

                VStack(alignment: .leading, spacing: 16) {
                    Text("common.releaseDate \(viewModel.releaseDate)")

                    Divider()

                    VStack(alignment: .leading) {
                        Text("common.overview")
                            .font(.title2)
                        Text(viewModel.movie.overview)
                            .foregroundStyle(.secondary)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
            }
        }
        .alert("common.error.title", isPresented: $viewModel.showAlert) {
            Button("common.cancel") {}
        }
    }
}

// MARK: - Preview
#Preview {
    MovieDetailView(viewModel: .init(
        movie: .mock,
        favoritesManager: FavoritesManager(repository: FavoritesRepositoryMock())
    ))
    .environmentObject(NavigationModel())
}
