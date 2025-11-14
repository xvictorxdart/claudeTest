//
//  LibraryDetailView.swift
//  LibraryShowcase
//
//  Created on 2025-11-14
//

import SwiftUI

struct LibraryDetailView: View {
    @StateObject private var viewModel: LibraryDetailViewModel
    @Environment(\.dismiss) private var dismiss

    init(library: Library) {
        _viewModel = StateObject(wrappedValue: LibraryDetailViewModel(library: library))
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // Header Section
                headerSection

                // Info Section
                infoSection

                // Demo Section
                demoSection

                // Links Section
                linksSection
            }
            .padding(.vertical)
        }
        .background(Color(.systemGroupedBackground))
        .navigationBarTitleDisplayMode(.inline)
        .loadingOverlay(isLoading: viewModel.isLoading)
        .alert("Error", isPresented: .constant(viewModel.errorMessage != nil)) {
            Button("OK") {
                viewModel.errorMessage = nil
            }
        } message: {
            if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
            }
        }
    }

    // MARK: - Subviews

    private var headerSection: some View {
        VStack(spacing: 16) {
            Text(viewModel.library.icon)
                .font(.system(size: 80))

            Text(viewModel.library.name)
                .font(.system(size: 28, weight: .bold))
                .foregroundColor(.primary)
                .multilineTextAlignment(.center)

            Text(viewModel.library.description)
                .font(.system(size: 16))
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
        }
        .frame(maxWidth: .infinity)
        .padding()
    }

    private var infoSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeader(title: "Information")

            VStack(alignment: .leading, spacing: 16) {
                InfoRow(icon: "person.fill", title: "Author", value: viewModel.library.author)
                InfoRow(icon: "number", title: "Version", value: viewModel.library.version)
                InfoRow(icon: "doc.text.fill", title: "License", value: viewModel.library.license)
            }
            .padding()
            .cardStyle()
            .padding(.horizontal)

            // Tags
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(viewModel.library.tags, id: \.self) { tag in
                        Text(tag)
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.brandPrimaryFallback)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color.brandPrimaryFallback.opacity(0.1))
                            .cornerRadius(16)
                    }
                }
                .padding(.horizontal)
            }
        }
    }

    private var demoSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeader(title: "Demo")
            DemoView(demoContent: viewModel.library.demoContent, demoType: viewModel.library.demoType)
        }
    }

    private var linksSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeader(title: "Resources")

            VStack(spacing: 12) {
                if let githubURL = viewModel.library.githubURL {
                    LinkButton(icon: "link.circle.fill", title: "GitHub Repository", color: .purple) {
                        viewModel.openURL(githubURL)
                    }
                }

                if let docsURL = viewModel.library.documentationURL {
                    LinkButton(icon: "book.fill", title: "Documentation", color: .blue) {
                        viewModel.openURL(docsURL)
                    }
                }

                if let instructions = viewModel.library.installationInstructions {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Installation")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.primary)

                        ScrollView(.horizontal, showsIndicators: false) {
                            Text(instructions)
                                .font(.system(size: 12, design: .monospaced))
                                .foregroundColor(.primary)
                                .padding()
                                .background(Color(.systemGray6))
                                .cornerRadius(8)
                        }
                    }
                    .padding()
                    .cardStyle()
                }
            }
            .padding(.horizontal)
        }
    }
}

// MARK: - Supporting Views

struct SectionHeader: View {
    let title: String

    var body: some View {
        Text(title)
            .font(.system(size: 22, weight: .bold))
            .foregroundColor(.primary)
            .padding(.horizontal)
    }
}

struct InfoRow: View {
    let icon: String
    let title: String
    let value: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 16))
                .foregroundColor(.brandPrimaryFallback)
                .frame(width: 24)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 12))
                    .foregroundColor(.subtitleText)

                Text(value)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.primary)
            }
        }
    }
}

struct LinkButton: View {
    let icon: String
    let title: String
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: icon)
                    .font(.system(size: 20))

                Text(title)
                    .font(.system(size: 16, weight: .medium))

                Spacer()

                Image(systemName: "arrow.up.right")
                    .font(.system(size: 14))
            }
            .foregroundColor(color)
            .padding()
            .background(color.opacity(0.1))
            .cornerRadius(12)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Preview
#Preview {
    NavigationStack {
        LibraryDetailView(library: Library.sample)
    }
}
