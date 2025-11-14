//
//  HomeViewModel.swift
//  LibraryShowcase
//
//  Created on 2025-11-14
//

import Foundation
import SwiftUI

@MainActor
class HomeViewModel: ObservableObject {
    @Published var libraries: [Library] = []
    @Published var filteredLibraries: [Library] = []
    @Published var searchText: String = ""
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let apiClient = APIClient.shared

    init(initialLibraries: [Library] = []) {
        self.libraries = initialLibraries
        self.filteredLibraries = initialLibraries
    }

    func loadLibraries() async {
        isLoading = true
        errorMessage = nil

        do {
            let fetchedLibraries = try await apiClient.fetchLibraries()
            self.libraries = fetchedLibraries
            self.filteredLibraries = fetchedLibraries
            isLoading = false
        } catch {
            errorMessage = error.localizedDescription
            isLoading = false
        }
    }

    func filterLibraries() {
        if searchText.isEmpty {
            filteredLibraries = libraries
        } else {
            filteredLibraries = libraries.filter { library in
                library.name.localizedCaseInsensitiveContains(searchText) ||
                library.description.localizedCaseInsensitiveContains(searchText) ||
                library.tags.contains { $0.localizedCaseInsensitiveContains(searchText) }
            }
        }
    }

    func refresh() async {
        await loadLibraries()
    }
}
