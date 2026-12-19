//
//  AuthenticationRepository.swift
//  Flashback-Records
//
//  Created by Matthew Lock on 08/12/2025.
//

protocol AuthenticationRepository {
    func signin() async throws -> User?
    func restoreUser() async throws -> User?
    func signout()
}
