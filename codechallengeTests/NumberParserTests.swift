//
//  NumberParserTests.swift
//  codechallenge
//  
//  Created by Reiner Pittinger on 18.12.25
//  Copyright © 2025 digital wave. All rights reserved.
    

import Testing
@testable import codechallenge

@MainActor
struct NumberParserTests {

    @Test func parseNumbers() throws {
        let numbers: [UInt8] = [4, 150, 12, 21, 136, 16, 3]
        let parser = DefaultNumberParser()
        let result = numbers.map {
            try! parser.parse(number: $0)
        }
        #expect(result.count == numbers.count)
    }

    @Test func itemConversion() async throws {
        let items = [
            Item(section: .section1, itemValue: .item2, showResult: true),
            Item(section: .section2, itemValue: .item3, showResult: false),
            Item(section: .section3, itemValue: .item4, showResult: true),
        ]

        let encoded = items.map { $0.encode() }
        let parser = DefaultNumberParser()
        var decoded: [Item] = []
        for i in encoded {
            let item = try parser.parse(number: i)
            decoded.append(item)
        }

        zip(items, decoded).forEach { original, decoded in
            #expect(original.section == decoded.section)
            #expect(original.value == decoded.value)
            #expect(original.showResult == decoded.showResult)
        }
    }

}

extension Item {

    func encode() -> UInt8 {
        var w = BitWriter()

        w.write(section.rawValue, bits: 2, shift: 0)
        w.write(value.rawValue, bits: 3, shift: 2)
        w.write(showResult ? 1 : 0, bits: 1, shift: 7)

        return w.value
    }

}

// Via ChatGPT
struct BitWriter {
    private(set) var value: UInt8 = 0

    mutating func write<T: FixedWidthInteger>(_ v: T, bits: Int, shift: Int) {
        value |= UInt8(v) << shift
    }
}

