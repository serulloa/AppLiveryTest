//
//  NavRootView.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 10/06/2026.
//

import SwiftUI

struct NavRootView: View {
    @StateObject private var nav = NavigationModel()
    private let persistenceError: Error?

    init(persistenceError: Error? = nil) {
        self.persistenceError = persistenceError
    }

    var body: some View {
        Group {
            switch nav.route {
            case .list:
                MovieListView(viewModel: .init())
            }
        }
        .environmentObject(nav)
    }
}
