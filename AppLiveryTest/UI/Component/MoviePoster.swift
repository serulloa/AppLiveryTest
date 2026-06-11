//
//  MoviePoster.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

import SwiftUI

struct MoviePoster: View {
    var image: URL?

    var body: some View {
        AsyncImage(url: image) { phase in // TODO: implement cache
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
    }
}

// MARK: - Constants
private extension MoviePoster {
    enum Constants {
        static let filmSystemName = "film"
        static let imageSize: CGSize = .init(width: 120, height: 180)
        static let cornerRadius: CGFloat = 8
    }
}

// MARK: - Preview
#Preview {
    MoviePoster(image: URL(string: "https://placecats.com/200/300"))
}
