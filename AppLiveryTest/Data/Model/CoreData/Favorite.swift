//
//  Favorite.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

import CoreData

@objc(Favorite)
nonisolated final class Favorite: NSManagedObject {
    @nonobjc static func fetchRequest() -> NSFetchRequest<Favorite> {
        NSFetchRequest<Favorite>(entityName: "Favorite")
    }

    @NSManaged var id: String?
    @NSManaged var title: String?
    @NSManaged var overview: String?
    @NSManaged var rating: Double
    @NSManaged var releaseDate: Date?
    @NSManaged var backdropURL: String?
    @NSManaged var imageURL: String?
    @NSManaged var voteCount: Int64

    func update(with movie: Movie) {
        self.id = movie.id
        self.title = movie.title
        self.overview = movie.overview
        self.rating = movie.rating
        self.backdropURL = movie.backdrop?.absoluteString
        self.imageURL = movie.image?.absoluteString
        self.releaseDate = movie.releaseDate
        self.voteCount = Int64(movie.voteCount)
    }

    func toDomain() -> Movie {
        .init(
            id: self.id ?? "",
            title: self.title ?? "",
            overview: self.overview ?? "",
            rating: self.rating,
            voteCount: Int(self.voteCount),
            releaseDate: self.releaseDate ?? .now,
            image: URL(string: self.imageURL ?? ""),
            backdrop: URL(string: self.backdropURL ?? "")
        )
    }
}
