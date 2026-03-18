//
//  MockAPI.swift
//  codechallenge
//  
//  Created by Reiner Pittinger on 17.12.25
//  Copyright © 2025 digital wave. All rights reserved.

import Foundation

class MockAPI: NumbersAPI, InputsAPI {

    var mockNumbers: [UInt8] = {
        let data: NumbersData = try! testData(filename:  "numbers.json")
        return data.numbers
    }()

    var mockInputs: [Int?] = {
        let data: InputsData = try! testData(filename: "inputs.json")
        return data.computationInput
    }()

    var shouldFail = false

    init(shouldFail: Bool = false) {
        self.shouldFail = shouldFail
    }

    private static func testData<T: Codable>(filename: String, decoder: JSONDecoder = .init()) throws -> T {
        guard let url = Bundle.main.url(forResource: filename, withExtension: nil) else {
            throw APIError.fileNotFound
        }

        let data = try Data(contentsOf: url)
        return try decoder.decode(T.self, from: data)
    }

    func fetchNumbers() async throws -> [UInt8] {
        if shouldFail {
            throw APIError.serviceUnavailable
        }

        return mockNumbers
    }
    
    func fetchInputs() async throws -> [Int?] {
        if shouldFail {
            throw APIError.serviceUnavailable
        }

        return mockInputs
    }

}
