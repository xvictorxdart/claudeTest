//
//  SplashViewModel.swift
//  LibraryShowcase
//
//  Created on 2025-11-14
//

import Foundation
import SwiftUI

@MainActor
class SplashViewModel: ObservableObject {
    @Published var isLoading = true
    @Published var errorMessage: String?
    @Published var appConfig: AppConfig?

    private let apiClient = APIClient.shared
    private let minimumDisplayTime = AppConfiguration.splashScreenMinimumDuration

    func loadInitialData() async {
        let startTime = Date()

        do {
            // Fetch configuration from backend
            let config = try await apiClient.fetchConfig()
            self.appConfig = config

            // Ensure splash screen shows for minimum duration
            let elapsedTime = Date().timeIntervalSince(startTime)
            let remainingTime = minimumDisplayTime - elapsedTime

            if remainingTime > 0 {
                try await Task.sleep(nanoseconds: UInt64(remainingTime * 1_000_000_000))
            }

            isLoading = false

        } catch {
            errorMessage = error.localizedDescription
            isLoading = false
        }
    }

    func retry() {
        isLoading = true
        errorMessage = nil
        Task {
            await loadInitialData()
        }
    }
}
