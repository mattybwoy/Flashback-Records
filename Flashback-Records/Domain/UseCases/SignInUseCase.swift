//
//  SigninUseCase.swift
//  Flashback-Records
//
//  Created by Matthew Lock on 09/12/2025.
//
protocol SignInUseCaseProtocol {
    func login() async throws -> User
}

struct SignInUseCase: SignInUseCaseProtocol {
    let authenticationRepository: AuthenticationRepository
    
    func login() async throws -> User {
        try await authenticationRepository.signin()
    }
}
