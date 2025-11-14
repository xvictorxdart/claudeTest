//
//  LibraryDetailViewModel.swift
//  LibraryShowcase
//
//  Created on 2025-11-14
//

import Foundation
import SwiftUI

@MainActor
class LibraryDetailViewModel: ObservableObject {
    @Published var library: Library
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let apiClient = APIClient.shared

    init(library: Library) {
        self.library = library
    }

    func loadLibraryDetails() async {
        isLoading = true
        errorMessage = nil

        do {
            let detailedLibrary = try await apiClient.fetchLibrary(id: library.id)
            self.library = detailedLibrary
            isLoading = false
        } catch {
            errorMessage = error.localizedDescription
            isLoading = false
        }
    }

    func openURL(_ urlString: String?) {
        guard let urlString = urlString,
              let url = URL(string: urlString) else {
            return
        }

        #if os(iOS)
        UIApplication.shared.open(url)
        #endif
    }
}
