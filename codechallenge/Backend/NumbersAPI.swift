//
//  NumbersAPI.swift
//  codechallenge
//  
//  Created by Reiner Pittinger on 17.12.25
//  Copyright © 2025 digital wave. All rights reserved.

import Foundation

protocol NumbersAPI: Sendable {
    func fetchNumbers() async throws -> [UInt8]
}
