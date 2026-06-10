//
//  MovieCard.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 10/06/2026.
//

import SwiftUI

struct MovieCard: View {
    let movie: Movie

    var body: some View {
        HStack(alignment: .top, spacing: Constants.spacing) {
            AsyncImage(url: movie.image) { phase in // TODO: implement cache
                switch phase {
                case .empty:
                    ProgressView()
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                case .failure:
                    Image(systemName: Constants.filmSystemName)
                        .imageScale(.large)
                        .foregroundStyle(.secondary)
                @unknown default:
                    EmptyView()
                }
            }
            .frame(width: Constants.imageSize.width, height: Constants.imageSize.height)
            .clipShape(RoundedRectangle(cornerRadius: Constants.cornerRadius))

            VStack(alignment: .leading, spacing: Constants.sSpacing) {
                Text(movie.title)
                    .font(.title)

                HStack(alignment: .top, spacing: .zero) {
                    Text(String(format: "%0.1f", movie.rating))
                        .font(.subheadline)
                    Image(systemName: "star")
                        .imageScale(.small)
                }
                .foregroundStyle(.secondary)

                Text(movie.overview)
                    .foregroundStyle(.tertiary)
            }
        }
    }
}

// MARK: - Constants
private extension MovieCard {
    enum Constants {
        static let filmSystemName = "film"
        static let imageSize: CGSize = .init(width: 120, height: 180)
        static let cornerRadius: CGFloat = 8
        static let spacing: CGFloat = 16
        static let sSpacing: CGFloat = 4
    }
}

// MARK: - Preview
#Preview {
    MovieCard(movie: .mock)
}
