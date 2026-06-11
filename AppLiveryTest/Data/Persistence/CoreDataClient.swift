//
//  CoreDataClient.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 11/06/2026.
//

import CoreData

final class CoreDataClient {
    static let shared = CoreDataClient()

    let container: NSPersistentContainer
    var error: Error?

    private init() {
        container = NSPersistentContainer(name: Constants.container)
        container.loadPersistentStores { [weak self] _, error in
            self?.error = error
        }
    }
}

// MARK: - Constants
private extension CoreDataClient {
    enum Constants {
        static let container = "AppLiveryTest"
    }
}
