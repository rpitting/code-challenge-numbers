//
//  SectionViewModel.swift
//  codechallenge
//  
//  Created by Reiner Pittinger on 12.03.26
//  Copyright © 2026 digital wave. All rights reserved.
    

import Foundation

@Observable
final class SectionViewModel: Identifiable {
    let id: Item.SectionIndex
    private(set) var items: [ItemViewModel]
    let title: String

    init(id: Item.SectionIndex, items: [ItemViewModel]) {
        self.id = id
        self.items = items.sorted()
        self.title = "SECTION \(id.rawValue)"
    }

    func setResult(_ result: ComputationResult, for itemID: ItemViewModel.ID) {
        guard let index = items.firstIndex(where: { $0.id == itemID }) else { return }
        items[index].result = result
        sortItems()
    }

    private func sortItems() {
        items.sort()
    }
}
