//
//  URLSessionExtensions.swift
//  codechallenge
//  
//  Created by Reiner Pittinger on 19.12.25
//  Copyright © 2025 digital wave. All rights reserved.
    
import Foundation

extension URLSession {

    func fetchData<T: Decodable>(_ type: T.Type, req: URLRequest, decoder: JSONDecoder = JSONDecoder()) async throws -> T {
        let result = try await data(for: req)
        guard let response = result.1 as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }

        guard response.statusCode == 200 else {
            throw APIError.invalidStatus(response.statusCode)
        }

        let data = result.0
        return try decoder.decode(T.self, from: data)
    }

}
