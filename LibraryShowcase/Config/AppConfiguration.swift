//
//  AppConfiguration.swift
//  LibraryShowcase
//
//  Created on 2025-11-14
//

import Foundation

/// Application configuration and environment settings
enum AppConfiguration {
    // MARK: - API Configuration

    /// Base URL for the API
    /// Change this to your actual backend URL
    static let apiBaseURL: String = {
        #if DEBUG
        return "https://api-dev.example.com"
        #else
        return "https://api.example.com"
        #endif
    }()

    /// Use mock data instead of real API calls
    /// Set to false when you have a real backend
    static let useMockData: Bool = {
        #if DEBUG
        return true // Use mock data in development
        #else
        return false // Use real API in production
        #endif
    }()

    // MARK: - App Information

    static let appVersion: String = {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0.0"
    }()

    static let buildNumber: String = {
        Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"
    }()

    // MARK: - UI Configuration

    /// Duration for splash screen minimum display time (in seconds)
    static let splashScreenMinimumDuration: TimeInterval = 2.0

    /// Animation duration for transitions
    static let defaultAnimationDuration: TimeInterval = 0.3
}
