//
//  APIClient.swift
//  LibraryShowcase
//
//  Created on 2025-11-14
//

import Foundation

/// HTTP Client for API requests
actor APIClient {
    static let shared = APIClient()

    private let baseURL: String
    private let session: URLSession
    private let useMockData: Bool

    private init() {
        self.baseURL = AppConfiguration.apiBaseURL
        self.useMockData = AppConfiguration.useMockData

        let configuration = URLSessionConfiguration.default
        configuration.timeoutIntervalForRequest = 30
        configuration.timeoutIntervalForResource = 60
        self.session = URLSession(configuration: configuration)
    }

    /// Fetch app configuration
    func fetchConfig() async throws -> AppConfig {
        if useMockData {
            return try await loadMockConfig()
        }
        return try await request(endpoint: .config)
    }

    /// Fetch all libraries
    func fetchLibraries() async throws -> [Library] {
        if useMockData {
            return Library.samples
        }
        return try await request(endpoint: .libraries)
    }

    /// Fetch specific library
    func fetchLibrary(id: String) async throws -> Library {
        if useMockData {
            guard let library = Library.samples.first(where: { $0.id == id }) else {
                throw NetworkError.noData
            }
            return library
        }
        return try await request(endpoint: .library(id: id))
    }

    // MARK: - Private Methods

    private func request<T: Decodable>(endpoint: APIEndpoint) async throws -> T {
        guard let url = URL(string: baseURL + endpoint.path) else {
            throw NetworkError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.rawValue
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        do {
            let (data, response) = try await session.data(for: request)

            guard let httpResponse = response as? HTTPURLResponse else {
                throw NetworkError.noData
            }

            guard (200...299).contains(httpResponse.statusCode) else {
                throw NetworkError.httpError(statusCode: httpResponse.statusCode)
            }

            let decoder = JSONDecoder()
            return try decoder.decode(T.self, from: data)

        } catch let error as NetworkError {
            throw error
        } catch let error as DecodingError {
            throw NetworkError.decodingError(error)
        } catch {
            throw NetworkError.unknown(error)
        }
    }

    private func loadMockConfig() async throws -> AppConfig {
        // Simulate network delay
        try await Task.sleep(nanoseconds: 1_000_000_000) // 1 second
        return AppConfig.sample
    }
}
