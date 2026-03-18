//
//  ItemViewModel.swift
//  codechallenge
//
//  Created by Reiner Pittinger on 12.03.26
//  Copyright © 2026 digital wave. All rights reserved.


import Foundation

@Observable
final class ItemViewModel: Identifiable, Comparable {

    let item: Item
    let title: String

    var id: Item.ID { item.id }
    var result: ComputationResult?

    private var sortScore: Int {
        // Primary sort: item.value.rawValue
        // Secondary sort: result
        item.value.rawValue * 1000 + (result ?? 0)
    }

    init(item: Item, result: ComputationResult? = nil) {
        self.item = item
        self.result = result
        self.title = "Item \(item.value.rawValue + 1)"
    }

    static func == (lhs: ItemViewModel, rhs: ItemViewModel) -> Bool {
        lhs.id == rhs.id
    }

    static func < (lhs: ItemViewModel, rhs: ItemViewModel) -> Bool {
        return lhs.sortScore < rhs.sortScore
    }

}
