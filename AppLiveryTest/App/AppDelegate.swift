//
//  AppDelegate.swift
//  AppLiveryTest
//
//  Created by Sergio Ulloa López on 10/06/2026.
//

import AppKit
import SwiftUI

class AppDelegate: NSObject, NSApplicationDelegate, NSWindowDelegate {
    private let loginItemManager = ManagerFactory.loginItem

    private var statusItem: NSStatusItem?
    private var window: NSWindow?

    func applicationDidFinishLaunching(_ notification: Notification) {
        statusItemSetup()
        loginItemManager.set()
    }
}

// MARK: - Status Item setup
extension AppDelegate {
    func statusItemSetup() {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        statusItem?.button?.image = NSImage(
            systemSymbolName: Constants.imageName,
            accessibilityDescription: Constants.accessibilityDescription
        )

        statusItem?.button?.action = #selector(statusItemAction)
        statusItem?.button?.target = self
    }

    func show() {
        NSApp.setActivationPolicy(.regular)

        if window == nil {
            let hosting = NSHostingController(rootView: NavRootView())
            let window = NSWindow(contentViewController: hosting)
            window.styleMask = [.titled, .closable, .miniaturizable, .resizable]
            window.setContentSize(Constants.contentSize)
            window.isReleasedWhenClosed = false
            window.delegate = self
            window.center()
            self.window = window
        }

        window?.makeKeyAndOrderFront(self)

        DispatchQueue.main.asyncAfter(deadline: .now() + Constants.activationDelay) {
            NSRunningApplication.current.activate(options: [.activateIgnoringOtherApps])
        }
    }

    func windowWillClose(_ notification: Notification) {
        NSApp.setActivationPolicy(.accessory)
    }

    @objc func statusItemAction() {
        show()
    }
}

// MARK: - Constants
private extension AppDelegate {
    enum Constants {
        static let imageName = "film"
        static let accessibilityDescription = "AppLiveryTest"
        static let contentSize = NSSize(width: 800, height: 600)
        static let activationDelay = 0.05
    }
}
