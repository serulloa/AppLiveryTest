//
//  MovieListView.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 09/06/2026.
//

import SwiftUI

struct MovieListView: View {
    @StateObject private var viewModel: MovieListViewModel

    init(viewModel: MovieListViewModel) {
        self._viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        Text("Hello World!")
    }
}

// MARK: - Preview
#Preview {
    MovieListView(viewModel: MovieListViewModel())
        .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
