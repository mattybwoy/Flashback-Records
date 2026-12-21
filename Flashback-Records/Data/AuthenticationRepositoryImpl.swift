//
//  AuthenticationRepositoryImpl.swift
//  Flashback-Records
//
//  Created by Matthew Lock on 09/12/2025.
//

final class AuthenticationRepositoryImpl: AuthenticationRepository {
    
    let apiClient: NetworkService
    
    init(apiClient: NetworkService) {
        self.apiClient = apiClient
    }
    
    func signin() async throws -> User {
        throw AuthenticationError.unauthorized
    }
    
    func restoreUser() async throws -> User? {
        nil
    }
    
    func signout() {
    }
}
