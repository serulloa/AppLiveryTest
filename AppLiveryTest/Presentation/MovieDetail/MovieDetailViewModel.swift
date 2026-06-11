//
//  MovieDetailViewModel.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

import Combine
import Foundation

class MovieDetailViewModel: ObservableObject {
    let movie: Movie

    var releaseDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        return formatter.string(from: movie.releaseDate)
    }

    init(movie: Movie) {
        self.movie = movie
    }
}
