//
//  InputsServiceTests.swift
//  codechallenge
//  
//  Created by Reiner Pittinger on 17.12.25
//  Copyright © 2025 digital wave. All rights reserved.
    
import Testing
import Foundation
@testable import codechallenge

@MainActor
struct InputsServiceTests {

    @Test func testFetchInputs() async throws {
        let expected = [10, 25, 17, 39, 1, 76, 4123]
        let service = MockAPI()
        let inputs = try await service.fetchInputs()
        #expect(inputs.count == expected.count)
        zip(inputs, expected).forEach { num, exp in
            #expect(num == exp)
        }
    }

}
