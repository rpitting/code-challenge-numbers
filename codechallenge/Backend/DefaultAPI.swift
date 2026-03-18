//
//  DefaultAPI.swift
//  codechallenge
//  
//  Created by Reiner Pittinger on 17.12.25
//  Copyright © 2025 digital wave. All rights reserved.

import Foundation

/// Default backend implementation
final class DefaultAPI: NumbersAPI, InputsAPI {

    private let session: URLSession

    init(session: URLSession = URLSession(configuration: .default)) {
        self.session = session
    }

    func fetchNumbers() async throws -> [UInt8] {
        let req = URLRequest(url: URL(string: "https://api.example.com/numbers.json")!)
        let data = try await session.fetchData(NumbersData.self, req: req)
        return data.numbers
    }

    func fetchInputs() async throws -> [Int?] {
        let req = URLRequest(url: URL(string: "https://api.example.com/inputs.json")!)
        let data = try await session.fetchData(InputsData.self, req: req)
        return data.computationInput
    }

}
