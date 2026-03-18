//
//  NumbersServiceTests.swift
//  codechallenge
//  
//  Created by Reiner Pittinger on 17.12.25
//  Copyright © 2025 digital wave. All rights reserved.

import Testing
import Foundation

@testable import codechallenge

struct NumbersServiceTests {

    @MainActor
    @Test func fetchNumbers() async throws {
        let expected = [4, 150, 12, 21, 136, 16, 3]
        let service = MockAPI()
        let numbers = try await service.fetchNumbers()
        #expect(numbers.count == expected.count)
        zip(numbers, expected).forEach { num, exp in
            #expect(num == exp)
        }
    }

    @MainActor
    @Test func invalidValues() async throws {
        #expect(throws: (any Error).self) {
            let _: NumbersData = try Bundle.testData(filename: "numbers-invalid", decoder: JSONDecoder())
        }
    }

}
