//
//  Color+Extensions.swift
//  LibraryShowcase
//
//  Created on 2025-11-14
//

import SwiftUI

extension Color {
    /// Primary brand color
    static let brandPrimary = Color("BrandPrimary", bundle: nil)

    /// Secondary brand color
    static let brandSecondary = Color("BrandSecondary", bundle: nil)

    /// Card background color
    static let cardBackground = Color(.systemBackground)

    /// Subtitle text color
    static let subtitleText = Color(.secondaryLabel)

    // Fallback colors if asset catalog colors are not available
    static var brandPrimaryFallback: Color {
        Color(red: 0.0, green: 0.478, blue: 1.0) // iOS blue
    }

    static var brandSecondaryFallback: Color {
        Color(red: 0.204, green: 0.780, blue: 0.349) // iOS green
    }
}
