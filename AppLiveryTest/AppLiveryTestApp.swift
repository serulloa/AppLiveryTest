//
//  AppLiveryTestApp.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 09/06/2026.
//

import SwiftUI
import CoreData

@main
struct AppLiveryTestApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            NavRootView(persistenceError: persistenceController.loadError)
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
                .onAppear(perform: onAppear)
        }
    }
}

// MARK: - Private
private extension AppLiveryTestApp {
    func onAppear() {
        LoginItemManager.set()
    }
}
