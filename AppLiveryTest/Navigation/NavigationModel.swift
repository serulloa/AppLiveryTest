//
//  NavigationModel.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 10/06/2026.
//

import Combine

@MainActor
final class NavigationModel: ObservableObject {
    @Published var route: Route = .list

    func showDetail(for movie: Movie) {
        route = .detail(movie: movie)
    }

    func back() {
        route = .list
    }

    func showFavoriteList() {
        route = .favorites
    }
}
