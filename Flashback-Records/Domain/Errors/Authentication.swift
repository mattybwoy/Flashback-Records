//
//  Authentication.swift
//  Flashback-Records
//
//  Created by Matthew Lock on 02/03/2026.
//

enum AuthenticationError: Error {
    case cancelled
    case network
    case unauthorized
    case keychainFailure
}
