//
//  ManagerFactory.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 10/06/2026.
//

enum ManagerFactory {
    static var persistence: PersistenceController { .shared }
    static var loginItem: LoginItemManager { .init() }
}
