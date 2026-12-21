//
//  RestoreSessionUseCase.swift
//  Flashback-Records
//
//  Created by Matthew Lock on 20/12/2026.
//
protocol RestoreSessionUseCaseProtocol {
    func restoreSession() async throws -> User?
}

struct RestoreSessionUseCase: RestoreSessionUseCaseProtocol {
    let authenticationRepository: AuthenticationRepository
    
    func restoreSession() async throws -> User? {
        try await authenticationRepository.restoreUser()
    }
}
