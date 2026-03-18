//
//  Item.swift
//  codechallenge
//  
//  Created by Reiner Pittinger on 18.12.25
//  Copyright © 2025 digital wave. All rights reserved.

import Foundation

/// A data item, parsed from a number from numbers API, xtended with a UUID to easily match
/// `Computation` and corresponding `Item`.
///
/// Could be `RawRepresentable` with `UInt8`, but the initializer does not allow to throw custom errors, e.g.
/// for invalid sections and or values.
nonisolated struct Item: Identifiable, Sendable {

    enum SectionIndex: Int, CaseIterable {
        case section1 = 0, section2, section3, section4
    }

    enum Value: Int, CaseIterable {
        case item1 = 0, item2, item3, item4, item5, item6
    }

    let id = UUID()

    let section: SectionIndex
    let value: Value
    let showResult: Bool

    init(section: SectionIndex, itemValue: Value, showResult: Bool) {
        self.section = section
        self.value = itemValue
        self.showResult = showResult
    }
}
