//
//  Persistence.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 09/06/2026.
//

import CoreData

struct PersistenceController {
    // MARK: - Static
    static let shared = PersistenceController()

    @MainActor
    static let preview: PersistenceController = {
        let result = PersistenceController(inMemory: true)
        let viewContext = result.container.viewContext
        for _ in 0..<10 {
            let newItem = Item(context: viewContext)
            newItem.timestamp = Date()
        }
        try? viewContext.save()
        return result
    }()

    // MARK: - Properties
    let container: NSPersistentContainer
    let loadError: Error?

    // MARK: - Init
    init(inMemory: Bool = false) {
        container = NSPersistentContainer(name: Constants.name)
        if inMemory {
            container.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: Constants.urlString)
        }

        container.persistentStoreDescriptions.first?.shouldMigrateStoreAutomatically = true
        container.persistentStoreDescriptions.first?.shouldInferMappingModelAutomatically = true

        var capturedError: Error?
        container.loadPersistentStores { _, error in
            capturedError = error
        }
        self.loadError = capturedError

        container.viewContext.automaticallyMergesChangesFromParent = true
        container.viewContext.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
    }
}

// MARK: - Constants
private extension PersistenceController {
    enum Constants {
        static let name = "AppLiveryTest"
        static let urlString = "/dev/null"
    }
}
