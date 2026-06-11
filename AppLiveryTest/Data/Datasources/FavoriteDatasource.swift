//
//  FavoriteDatasource.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

import CoreData

struct FavoriteDatasource {
    private let coreData: CoreDataClient

    init(coreData: CoreDataClient) {
        self.coreData = coreData
    }

    func addFavorite(_ movie: Movie) async throws {
        let context = coreData.container.newBackgroundContext()

        try await context.perform {
            let request = Favorite.fetchRequest()
            request.predicate = .init(format: "id == %@", movie.id)
            request.fetchLimit = 1

            let favorite = try context.fetch(request).first ?? Favorite(context: context)
            favorite.update(with: movie)

            guard context.hasChanges else { return }
            try context.save()
        }
    }

    func removeFavorite(id: String) async throws {
        let context = coreData.container.newBackgroundContext()

        try await context.perform {
            let request = Favorite.fetchRequest()
            request.predicate = .init(format: "id == %@", id)

            for object in try context.fetch(request) {
                context.delete(object)
            }

            guard context.hasChanges else { return }
            try context.save()
        }
    }

    func fetchAll() async throws -> [Movie] {
        let context = coreData.container.newBackgroundContext()

        return try await context.perform {
            let request = Favorite.fetchRequest()
            return try context.fetch(request).map { $0.toDomain() }
        }
    }
}
