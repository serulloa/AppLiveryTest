//
//  LoginItemManager.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 10/06/2026.
//

import ServiceManagement

struct LoginItemManager {
    func set() {
        #if RELEASE
        SMLoginItemSetEnabled(Constants.helperBundle as CFString, true)
        #endif
    }
}

// MARK: - Constants
private extension LoginItemManager {
    enum Constants {
        static let helperBundle = "sulloa.AppLiveryTest.LauncherHelper"
    }
}
