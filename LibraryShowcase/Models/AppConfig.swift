//
//  AppConfig.swift
//  LibraryShowcase
//
//  Created on 2025-11-14
//

import Foundation

/// Configuration data received from backend on app launch
struct AppConfig: Codable {
    let appVersion: String
    let minSupportedVersion: String
    let libraries: [Library]
    let featuredLibraryIds: [String]?
    let updateMessage: String?

    enum CodingKeys: String, CodingKey {
        case appVersion = "app_version"
        case minSupportedVersion = "min_supported_version"
        case libraries
        case featuredLibraryIds = "featured_library_ids"
        case updateMessage = "update_message"
    }
}

// MARK: - Sample Data
extension AppConfig {
    static let sample = AppConfig(
        appVersion: "1.0.0",
        minSupportedVersion: "1.0.0",
        libraries: Library.samples,
        featuredLibraryIds: ["1", "3"],
        updateMessage: nil
    )
}
