//
//  Computation.swift
//  codechallenge
//  
//  Created by Reiner Pittinger on 18.12.25
//  Copyright © 2025 digital wave. All rights reserved.
    

import Foundation

/// A single unit of computation work.
struct Computation {
    let input: Int
    let itemId: Item.ID
    let itemSection: Item.SectionIndex

    init(input: Int, itemId: Item.ID, itemSection: Item.SectionIndex) {
        self.input = input
        self.itemId = itemId
        self.itemSection = itemSection
    }

}
