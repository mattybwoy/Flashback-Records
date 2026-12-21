//
//  SignOutUseCase.swift
//  Flashback-Records
//
//  Created by Matthew Lock on 20/12/2026.
//

protocol SignOutUseCaseProtocol {
    func signOut ()
}

struct SignOutUseCase: SignOutUseCaseProtocol {
    let authenticationRepository: AuthenticationRepository
    
    func signOut() {
        authenticationRepository.signout()
    }
}
