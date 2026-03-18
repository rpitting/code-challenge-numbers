//
//  NumberParser.swift
//  codechallenge
//  
//  Created by Reiner Pittinger on 17.12.25
//  Copyright © 2025 digital wave. All rights reserved.
    
import Foundation

protocol NumberParser {
    func parse(number: UInt8) throws -> Item
}

enum NumberParserError: Swift.Error {
    case invalidSection
    case invalidItemValue
}

final class DefaultNumberParser: NumberParser {

    nonisolated func parse(number: UInt8) throws -> Item {
        let sectionRaw = number.bits(from: 0, length: 2)
        let itemValueRaw = number.bits(from: 2, length: 3)
        let showResult = number.bits(from: 7, length: 1) == 1

        guard let sectionIndex = Item.SectionIndex(rawValue: Int(sectionRaw)) else {
            throw NumberParserError.invalidSection
        }

        guard let itemValue = Item.Value(rawValue: Int(itemValueRaw)) else {
            throw NumberParserError.invalidItemValue
        }

        return Item(section: sectionIndex, itemValue: itemValue, showResult: showResult)
    }
}

// Via ChatGPT
extension FixedWidthInteger {

    nonisolated func bits(from start: Int, length: Int) -> Self {
        precondition(start >= 0 && length > 0)
        precondition(start + length <= Self.bitWidth)

        let mask = (Self(1) << length) - 1
        return (self >> start) & mask
    }
}
