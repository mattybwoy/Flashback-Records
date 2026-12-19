//
//  AccountCreationViewModel.swift
//  Flashback-Records
//
//  Created by Matthew Lock on 28/06/2026.
//

import SwiftUI

protocol AccountCreationScreenNavigationDelegate: AnyObject {
    func returnToProfileScreen()
    func navigateToLoginScreen()
}

@MainActor
final class AccountCreationViewModel: ObservableObject {
    
    @Published var userState: UserState = .notLoggedIn
    let navigationDelegate: AccountCreationScreenNavigationDelegate
    let oauthService: OAuthService
    
    init(
        navigationDelegate: AccountCreationScreenNavigationDelegate,
        oauthService: OAuthService
    ) {
        self.navigationDelegate = navigationDelegate
        self.oauthService = oauthService
        userState = .notLoggedIn
    }
    
    func signUp() async throws -> Void {
        userState = .loading
//        do {
//            let result = try await oauthService.authorize()
//            switch result {
//            case .success(let user):
//                userState = .loggedIn(user)
//                return user
//            case .failure(let error):
//                print(error.localizedDescription)
//                throw error
//            }
//        } catch {
//            userState = .error(error)
//            throw error
//        }
    }
    
    func didTappedBack() {
        userState = .notLoggedIn
        navigationDelegate.returnToProfileScreen()
    }
    
    func didTappedSignIn() {
        userState = .notLoggedIn
        navigationDelegate.navigateToLoginScreen()
    }
    
}
