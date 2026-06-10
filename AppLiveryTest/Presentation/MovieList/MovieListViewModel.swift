//
//  MovieListViewModel.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 09/06/2026.
//

import Combine

class MovieListViewModel: ObservableObject {
    @Published private(set) var movies: [Movie] = [.mock, .mock, .mock, .mock]
}
