//
//  TestHelpers.swift
//  codechallenge
//  
//  Created by Reiner Pittinger on 17.12.25
//  Copyright © 2025 digital wave. All rights reserved.
    
import Foundation

final class TestHelpers {

}

extension Bundle {

    enum Error: Swift.Error {
        case fileNotFound
    }

    static var testBundle: Bundle {
        Bundle(for: TestHelpers.self)
    }

    static func testData<T: Codable>(filename: String, decoder: JSONDecoder = .init()) throws -> T {
        guard let url = testBundle.url(forResource: filename, withExtension: nil) else {
            throw Error.fileNotFound
        }

        let data = try Data(contentsOf: url)
        return try decoder.decode(T.self, from: data)
    }
}
