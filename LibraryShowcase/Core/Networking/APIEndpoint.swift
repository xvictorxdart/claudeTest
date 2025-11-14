//
//  APIEndpoint.swift
//  LibraryShowcase
//
//  Created on 2025-11-14
//

import Foundation

/// API endpoint definitions
enum APIEndpoint {
    case config
    case libraries
    case library(id: String)

    var path: String {
        switch self {
        case .config:
            return "/api/config"
        case .libraries:
            return "/api/libraries"
        case .library(let id):
            return "/api/libraries/\(id)"
        }
    }

    var method: HTTPMethod {
        switch self {
        case .config, .libraries, .library:
            return .get
        }
    }
}

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = "DELETE"
}
