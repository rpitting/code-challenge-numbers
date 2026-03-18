//
//  APIFactory.swift
//  codechallenge
//
//  Created by Reiner Pittinger on 17.12.25
//  Copyright © 2025 digital wave. All rights reserved.

import Foundation

struct APIFactory {

    var makeNumbersAPI: (_ useMock: Bool) -> any NumbersAPI
    var makeInputsAPI: (_ useMock: Bool) -> any InputsAPI

    static func `default`() -> APIFactory {
        return APIFactory(
            makeNumbersAPI: { useMock in useMock ? MockAPI() : DefaultAPI() as any NumbersAPI },
            makeInputsAPI: { useMock in useMock ? MockAPI() : DefaultAPI() as any InputsAPI }
        )
    }
}
