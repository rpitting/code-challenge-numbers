//
//  ContentViewModelTests.swift
//  codechallenge
//  
//  Created by Reiner Pittinger on 17.12.25
//  Copyright © 2025 digital wave. All rights reserved.
    
import Foundation
import Testing

@testable import codechallenge

@MainActor
struct ContentViewModelTests {

    private func makeFactory(api: MockAPI) -> APIFactory {
        APIFactory(
            makeNumbersAPI: { _ in api },
            makeInputsAPI: { _ in api }
        )
    }

    @Test func fetchFailed() async throws {
        let mockApi = MockAPI(shouldFail: true)
        let viewModel = ContentViewModel(factory: makeFactory(api: mockApi), parser: DefaultNumberParser())
        await viewModel.fetchData()
        #expect(viewModel.fetchError != nil)
    }

    @Test func fetchSuccess() async throws {
        let mockApi = MockAPI()
        let numbers: [UInt8] = [4, 150, 12, 21, 136, 16, 3]
        let inputs = [10, 25, nil, 39, 1, 76, 4123]
        mockApi.mockNumbers = numbers
        mockApi.mockInputs = inputs
        let viewModel = ContentViewModel(factory: makeFactory(api: mockApi), parser: DefaultNumberParser())
        await viewModel.fetchData()
        #expect(viewModel.computations.count == inputs.count(where: { $0 != nil }))
    }

    @Test func numberConversion() async throws {
        let items: [Item] = [
            .init(section: .section1, itemValue: .item4, showResult: false),
            .init(section: .section2, itemValue: .item6, showResult: false),
            .init(section: .section3, itemValue: .item1, showResult: false),
        ]

        let numbers = items.map { $0.numberValue }
        let parser = DefaultNumberParser()

        let parsedItems = try numbers.map { try parser.parse(number: $0) }
        zip(items, parsedItems).forEach { item, parsed in
            #expect(item.section == parsed.section)
            #expect(item.value == parsed.value)
            #expect(item.showResult == parsed.showResult)
        }
    }

    @Test func sortOrder() async throws {
        // Sort order = order of API
        let items: [Item] = [
            .init(section: .section1, itemValue: .item4, showResult: false),
            .init(section: .section1, itemValue: .item4, showResult: false),
            .init(section: .section1, itemValue: .item4, showResult: false),
        ]
        let mockApi = MockAPI()
        mockApi.mockNumbers = items.map { $0.numberValue }
        mockApi.mockInputs = [90, 95, 10] // Unsorted

        let viewModel = ContentViewModel(factory: makeFactory(api: mockApi), parser: DefaultNumberParser())
        await viewModel.fetchData()
        let ids = viewModel.listData.first!.items.map(\.id)
        let expecedIdsAfterCompuation = [ids[2], ids[0], ids[1]]

        await viewModel.startComputations()
        try await Task.sleep(for: .seconds(1)) // TODO: Optimize to wait for end of computations
        let idsAfterComputation = viewModel.listData.first!.items.map(\.id)
        #expect(idsAfterComputation == expecedIdsAfterCompuation)
    }

}

extension Item {

    var numberValue: UInt8 {
        UInt8(section.rawValue)
            | (UInt8(value.rawValue) << 2)
            | (showResult ? 1 << 7 : 0)
    }
}
