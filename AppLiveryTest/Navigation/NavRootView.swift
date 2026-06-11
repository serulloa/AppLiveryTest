//
//  NavRootView.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 10/06/2026.
//

import SwiftUI

struct NavRootView: View {
    @StateObject private var nav = NavigationModel()
    private let persistenceController = ManagerFactory.persistence

    var body: some View {
        ViewFactory.make(for: nav.route)
            .frame(minWidth: 800, minHeight: 600)
            .environmentObject(nav)
            .environment(\.managedObjectContext, persistenceController.container.viewContext)
    }

    // TODO: manage persistence init error
}
