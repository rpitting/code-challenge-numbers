//
//  ContentViewModel.swift
//  codechallenge
//  
//  Created by Reiner Pittinger on 17.12.25
//  Copyright © 2025 digital wave. All rights reserved.

import Foundation
import SwiftUI
import OSLog
import Combine

private let logger = Logger(subsystem: codechallengeApp.logSubsystem, category: "ContentViewModel")
private let perfPoster = OSSignposter(subsystem: codechallengeApp.logSubsystem, category: "ContentViewModel")

typealias ComputationResult = Int

@Observable @MainActor
class ContentViewModel {

    // MARK: -

    var useMockData = true

    var requestsShouldFail = false

    private let factory: APIFactory

    private let parser: NumberParser

    private(set) var listData: [SectionViewModel] = []

    private(set) var fetchError: Error?

    /// The list of computations to perform.
    ///
    /// A seperate array for computations is more flexible to handle in our use case
    private(set) var computations: [Computation] = []

    private var computationTask: Task<Void, Never>?

    // MARK: -

    init(factory: APIFactory, parser: NumberParser) {
        self.factory = factory
        self.parser = parser
    }

    func fetchData() async {
        await cancelComputations()
        resetData()

        do {
            // Numbers and inputs array items correspond to each other, so we have to query both
            let numbersAPI = factory.makeNumbersAPI(useMockData)
            let inputsAPI = factory.makeInputsAPI(useMockData)

            if useMockData && requestsShouldFail {
                (numbersAPI as? MockAPI)?.shouldFail = true
                (inputsAPI as? MockAPI)?.shouldFail = true
            }

            // Fetch in parallel, wait until both APIs replied
            async let numbers = numbersAPI.fetchNumbers()
            async let inputs = inputsAPI.fetchInputs()

            let parsedData = try await parseData(numbers: numbers, inputs: inputs)

            listData = buildListData(items: parsedData.0)
            computations = parsedData.1
        } catch {
            fetchError = error
        }
    }

    private func resetData() {
        listData = []
        fetchError = nil
        computations.removeAll()
    }

    private func parseData(numbers: [UInt8], inputs: [Int?]) -> (items: [Item], computations: [Computation]) {
        var computations: [Computation] = []

        let items: [Item] = numbers.enumerated().compactMap { it in
            let number = it.element
            do {
                let item = try parser.parse(number: number)
                if it.offset < inputs.count, let input = inputs[it.offset] {
                    computations.append(Computation(input: input, itemId: item.id, itemSection: item.section))
                }
                return item
            } catch {
                logger.error("Invalid input: \(number) - \(error)")
                return nil
            }
        }

        return (items, computations)
    }

    private func buildListData(items: [Item]) -> [SectionViewModel] {
        // Group by section
        let perfState = perfPoster.beginInterval("Build List Data")

        var mapping: [Item.SectionIndex: [ItemViewModel]] = [:]
        items.forEach { item in
            var sectionItems = mapping[item.section] ?? []
            sectionItems.append(ItemViewModel(item: item))
            mapping[item.section] = sectionItems
        }

        // First sort only by item value
        let result = mapping.keys.sorted(by: { $0.rawValue < $1.rawValue }).map { section in
            let sectionVM = SectionViewModel(id: section, items: mapping[section] ?? [])
            return sectionVM
        }

        perfPoster.endInterval("Build List Data", perfState)

        return result
    }

    func startComputations() async {
        await cancelComputations()

        computationTask = Task {
            await withTaskGroup { group in
                for computation in computations {
                    group.addTask {
                        let result = await self.performComputation(computation)
                        await MainActor.run {
                            self.handleComputationResult(result, for: computation)
                        }
                    }
                }
            }
        }
    }

    private func cancelComputations() async {
        if let prevTask = computationTask {
            prevTask.cancel()
            // Wait for previous task to finish (e.g. update UI)
            _ = await prevTask.value
        }

        computationTask = nil
    }

    private func handleComputationResult(_ result: ComputationResult, for computation: Computation) {
        guard let section = listData.first(where: { $0.id == computation.itemSection }) else { return }
        section.setResult(result, for: computation.itemId)
    }

    @concurrent private func performComputation(_ computation: Computation) async -> ComputationResult {
        return computation.input.quotientAndRemainder(dividingBy: 100).remainder
    }

}
