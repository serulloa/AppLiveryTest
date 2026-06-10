//
//  AppDelegate.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 10/06/2026.
//

import AppKit

class AppDelegate: NSObject, NSApplicationDelegate {
    func applicationDidFinishLaunching(_ notification: Notification) {
        guard !NSWorkspace.shared
            .runningApplications
            .contains(where: { $0.bundleIdentifier == Constants.mainAppBundle }) else {
            NSApp.terminate(nil)
            return
        }

        let mainAppURL = Bundle.main.bundleURL
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .deletingLastPathComponent()

        let config = NSWorkspace.OpenConfiguration()
        NSWorkspace.shared.openApplication(at: mainAppURL, configuration: config) { _, _ in
            DispatchQueue.main.async {
                NSApp.terminate(nil)
            }
        }
    }
}

// MARK: - Constants
private extension AppDelegate {
    enum Constants {
        static let mainAppBundle = "sulloa.AppLiveryTest"
    }
}
