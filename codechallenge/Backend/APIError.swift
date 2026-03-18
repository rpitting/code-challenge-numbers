//
//  APIError.swift
//  codechallenge
//  
//  Created by Reiner Pittinger on 18.12.25
//  Copyright © 2025 digital wave. All rights reserved.
    

import Foundation

/// Errors returned by the backend API
enum APIError: Swift.Error, LocalizedError {
    case invalidResponse
    case invalidStatus(Int)
    case noData
    case fileNotFound
    case serviceUnavailable

    var errorDescription: String? {
        switch self {
        case .invalidResponse:
            "Invalid Response (expected HTTP response)"
        case .invalidStatus(let code):
            "Invalid Status Code (\(code))"
        case .noData:
            "No Data Returned"
        case .fileNotFound:
            "File Not Found"
        case .serviceUnavailable:
            "Service Unavailable"
        }
    }
}
