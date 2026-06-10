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

    func showDetail(for id: String) {
        route = .detail(id: id)
    }
}
