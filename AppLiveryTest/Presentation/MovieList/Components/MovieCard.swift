//
//  MovieCard.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 10/06/2026.
//

import SwiftUI

struct MovieCard: View {
    let movie: Movie
    let isFavorite: Bool
    let onFavorite: () -> Void

    var body: some View {
        HStack(alignment: .top, spacing: Constants.spacing) {
            MoviePoster(image: movie.image)

            VStack(alignment: .leading, spacing: Constants.sSpacing) {
                Text(movie.title)
                    .font(.title)

                HStack(alignment: .top, spacing: .zero) {
                    Text(String(format: "%0.1f", movie.rating))
                        .font(.subheadline)
                    Image(systemName: "star.fill")
                        .imageScale(.small)
                }
                .foregroundStyle(.secondary)

                Text(movie.overview)
                    .foregroundStyle(.tertiary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            Button {
                onFavorite()
            } label: {
                Image(systemName: isFavorite ? "heart.fill" : "heart")
                    .imageScale(.large)
                    .foregroundStyle(isFavorite ? .red : .primary)
            }
            .buttonStyle(.plain)
        }
    }
}

// MARK: - Constants
private extension MovieCard {
    enum Constants {
        static let spacing: CGFloat = 16
        static let sSpacing: CGFloat = 4
    }
}

// MARK: - Preview
#Preview {
    MovieCard(movie: .mock, isFavorite: .random()) {
        print("on favorite")
    }
}
