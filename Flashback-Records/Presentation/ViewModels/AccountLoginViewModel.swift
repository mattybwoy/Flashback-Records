//
//  AccountLoginViewModel.swift
//  Flashback-Records
//
//  Created by Matthew Lock on 04/07/2026.
//

import SwiftUI

protocol AccountLoginScreenNavigationDelegate: AnyObject {
    func returnToProfileScreen()
    func navigateToAccountCreationScreen()
}

@MainActor
final class AccountLoginViewModel: ObservableObject {
    
    @Published var userState: UserState = .notLoggedIn
    
    let navigationDelegate: AccountLoginScreenNavigationDelegate
    
    private let signinUseCase: SignInUseCase
    
    init(
        navigationDelegate: AccountLoginScreenNavigationDelegate,
        signinUseCase: SignInUseCase
    ) {
        self.navigationDelegate = navigationDelegate
        self.signinUseCase = signinUseCase
        userState = .notLoggedIn
    }
    
    func login() async {
        userState = .loading
        do {
            let user = try await signinUseCase.login()
            userState = .loggedIn(user)
        } catch AuthenticationError.cancelled {
            userState = .notLoggedIn
        } catch {
            userState = .error(error)
        }
    }
    
    func didTappedBack() {
        userState = .notLoggedIn
        navigationDelegate.returnToProfileScreen()
    }
    
    func didTappedAccountCreationScreen() {
        userState = .notLoggedIn
        navigationDelegate.navigateToAccountCreationScreen()
    }
    
}
