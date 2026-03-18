//
//  InputsData.swift
//  codechallenge
//  
//  Created by Reiner Pittinger on 17.12.25
//  Copyright © 2025 digital wave. All rights reserved.

import Foundation

struct InputsData: Codable {

    enum CodingKeys: String, CodingKey {
        case computationInput = "computation_input"
    }

    let computationInput: [Int?]
}
