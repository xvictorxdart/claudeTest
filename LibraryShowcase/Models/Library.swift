//
//  Library.swift
//  LibraryShowcase
//
//  Created on 2025-11-14
//

import Foundation

/// Represents a library/project to showcase
struct Library: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let description: String
    let icon: String
    let tags: [String]
    let version: String
    let author: String
    let license: String
    let githubURL: String?
    let documentationURL: String?
    let installationInstructions: String?
    let demoType: DemoType
    let demoContent: DemoContent?

    enum DemoType: String, Codable {
        case interactive
        case video
        case images
        case code
    }
}

/// Content for the demo section
struct DemoContent: Codable, Hashable {
    let title: String
    let description: String
    let codeSnippets: [CodeSnippet]?
    let imageURLs: [String]?
    let videoURL: String?

    struct CodeSnippet: Codable, Hashable {
        let language: String
        let code: String
        let description: String?
    }
}

// MARK: - Sample Data
extension Library {
    static let sample = Library(
        id: "1",
        name: "SwiftUI Utils",
        description: "A modern SwiftUI toolkit for rapid iOS development with reusable components and utilities.",
        icon: "📱",
        tags: ["SwiftUI", "UI", "Utils", "iOS"],
        version: "1.0.0",
        author: "Victor Dart",
        license: "MIT",
        githubURL: "https://github.com/yourusername/swiftui-utils",
        documentationURL: "https://docs.example.com/swiftui-utils",
        installationInstructions: "Swift Package Manager:\n.package(url: \"https://github.com/yourusername/swiftui-utils\", from: \"1.0.0\")",
        demoType: .code,
        demoContent: DemoContent(
            title: "Quick Start",
            description: "Here's how to use SwiftUI Utils in your project",
            codeSnippets: [
                DemoContent.CodeSnippet(
                    language: "swift",
                    code: """
                    import SwiftUIUtils

                    struct ContentView: View {
                        var body: some View {
                            CustomButton("Tap me!") {
                                print("Button tapped")
                            }
                        }
                    }
                    """,
                    description: "Basic usage example"
                )
            ],
            imageURLs: nil,
            videoURL: nil
        )
    )

    static let samples: [Library] = [
        sample,
        Library(
            id: "2",
            name: "NetworkKit",
            description: "Simple and elegant networking layer for Swift applications with async/await support.",
            icon: "🔧",
            tags: ["Networking", "API", "Swift"],
            version: "2.1.0",
            author: "Victor Dart",
            license: "MIT",
            githubURL: "https://github.com/yourusername/networkkit",
            documentationURL: nil,
            installationInstructions: "CocoaPods:\npod 'NetworkKit', '~> 2.1'",
            demoType: .code,
            demoContent: DemoContent(
                title: "Making API Calls",
                description: "Simple API requests with NetworkKit",
                codeSnippets: [
                    DemoContent.CodeSnippet(
                        language: "swift",
                        code: """
                        let response = try await NetworkKit
                            .shared
                            .request(.get, "https://api.example.com/data")
                        """,
                        description: "GET request example"
                    )
                ],
                imageURLs: nil,
                videoURL: nil
            )
        ),
        Library(
            id: "3",
            name: "DesignSystem",
            description: "Comprehensive design system with reusable UI components, colors, and typography for consistent app design.",
            icon: "🎨",
            tags: ["Design", "UI", "Components"],
            version: "1.5.2",
            author: "Victor Dart",
            license: "Apache 2.0",
            githubURL: "https://github.com/yourusername/design-system",
            documentationURL: "https://design.example.com",
            installationInstructions: "Swift Package Manager:\n.package(url: \"https://github.com/yourusername/design-system\", from: \"1.5.0\")",
            demoType: .interactive,
            demoContent: DemoContent(
                title: "Component Gallery",
                description: "Explore all available components",
                codeSnippets: nil,
                imageURLs: nil,
                videoURL: nil
            )
        )
    ]
}
