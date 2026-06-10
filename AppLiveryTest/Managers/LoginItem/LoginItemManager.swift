//
//  LoginItemManager.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 10/06/2026.
//

import ServiceManagement

enum LoginItemManager {
    @discardableResult
    static func set() -> Bool {
        SMLoginItemSetEnabled(Constants.helperBundle as CFString, true)
    }
}

// MARK: - Constants
private extension LoginItemManager {
    enum Constants {
        static let helperBundle = "sulloa.AppLiveryTest.LauncherHelper"
    }
}
