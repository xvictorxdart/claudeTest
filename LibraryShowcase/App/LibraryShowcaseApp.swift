//
//  LibraryShowcaseApp.swift
//  LibraryShowcase
//
//  Created on 2025-11-14
//

import SwiftUI

@main
struct LibraryShowcaseApp: App {
    @StateObject private var coordinator = AppCoordinator()

    var body: some Scene {
        WindowGroup {
            coordinator.rootView
        }
    }
}
