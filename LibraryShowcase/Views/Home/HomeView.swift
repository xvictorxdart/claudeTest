//
//  HomeView.swift
//  LibraryShowcase
//
//  Created on 2025-11-14
//

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel: HomeViewModel

    init(libraries: [Library] = []) {
        _viewModel = StateObject(wrappedValue: HomeViewModel(initialLibraries: libraries))
    }

    var body: some View {
        NavigationStack {
            ZStack {
                // Background
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()

                if viewModel.filteredLibraries.isEmpty && !viewModel.isLoading {
                    emptyStateView
                } else {
                    libraryListView
                }
            }
            .navigationTitle("My Libraries")
            .searchable(text: $viewModel.searchText, prompt: "Search libraries...")
            .onChange(of: viewModel.searchText) { _, _ in
                viewModel.filterLibraries()
            }
            .refreshable {
                await viewModel.refresh()
            }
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
    }

    // MARK: - Subviews

    private var libraryListView: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(viewModel.filteredLibraries) { library in
                    NavigationLink(destination: LibraryDetailView(library: library)) {
                        LibraryCardView(library: library)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .padding(.vertical)
        }
    }

    private var emptyStateView: some View {
        VStack(spacing: 16) {
            Image(systemName: "tray.fill")
                .font(.system(size: 60))
                .foregroundColor(.gray)

            Text("No Libraries Found")
                .font(.system(size: 20, weight: .semibold))
                .foregroundColor(.primary)

            Text("Try adjusting your search or add new libraries")
                .font(.system(size: 14))
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
        }
    }
}

// MARK: - Preview
#Preview {
    HomeView(libraries: Library.samples)
}
