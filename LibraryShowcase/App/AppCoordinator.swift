//
//  AppCoordinator.swift
//  LibraryShowcase
//
//  Created on 2025-11-14
//

import SwiftUI

/// Coordinates navigation and app state
@MainActor
class AppCoordinator: ObservableObject {
    @Published var showSplash = true
    @Published var appConfig: AppConfig?

    var rootView: some View {
        ZStack {
            if showSplash {
                SplashView(isActive: $showSplash, appConfig: $appConfig)
                    .transition(.opacity)
            } else {
                mainContentView
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: AppConfiguration.defaultAnimationDuration), value: showSplash)
    }

    private var mainContentView: some View {
        HomeView(libraries: appConfig?.libraries ?? [])
    }
}
