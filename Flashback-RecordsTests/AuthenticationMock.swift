//
//  AuthenticationMock.swift
//  Flashback-Records
//
//  Created by Matthew Lock on 23/03/2026.
//
@testable import Flashback_Records

final class AuthenticationMock: AuthenticationRepository {

    // MARK: - Stubbed results

    /// User returned by `signin()` when `signinError` is nil
    var signinResult: User?
    /// User returned by `restoreUser()` when `restoreUserError` is nil
    var restoreUserResult: User?
    var signinError: Error?
    var restoreUserError: Error?

    // MARK: - Call tracking

    private(set) var signinCallCount = 0
    private(set) var restoreUserCallCount = 0
    private(set) var signoutCallCount = 0

    // MARK: - AuthenticationRepository

    func signin() async throws -> User {
        signinCallCount += 1
        if let signinError {
            throw signinError
        }
        
        guard let signinResult else {
            throw AuthenticationError.unauthorized
        }
        return signinResult
    }

    func restoreUser() async throws -> User? {
        restoreUserCallCount += 1
        if let restoreUserError {
            throw restoreUserError
        }
        return restoreUserResult
    }

    func signout() {
        signoutCallCount += 1
        // Signing out clears any restorable session
        restoreUserResult = nil
    }
}
