//
//  PomodoroAppApp.swift
//  PomodoroApp
//
//  Created on 2025-11-04.
//

import SwiftUI

@main
struct PomodoroAppApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        #if os(macOS)
        .windowStyle(.hiddenTitleBar)
        .defaultSize(width: 400, height: 600)
        #endif
    }
}
