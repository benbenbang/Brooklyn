//
//  AppDelegate.swift
//  BrooklynPreferences
//
//  Created by Pedro Carrasco on 19/02/2019.
//  Copyright © 2019 Pedro Carrasco. All rights reserved.
//

import Cocoa

@main
class AppDelegate: NSObject, NSApplicationDelegate {
    @IBOutlet var window: NSWindow!

    private var controller: PreferencesWindowController?

    func applicationDidFinishLaunching(_: Notification) {
        controller = PreferencesWindowController(windowNibName: PreferencesWindowController.identifier)
        controller?.window?.makeKeyAndOrderFront(self)
    }
}
