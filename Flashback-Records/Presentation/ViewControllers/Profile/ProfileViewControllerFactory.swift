//
//  ProfileScreenViewControllerFactory.swift
//  Flashback-Records
//
//  Created by Matthew Lock on 08/06/2026.
//

import Foundation

protocol ProfileViewControllerFactory {
    func makeProfileViewController(
        navigationDelegate: ProfileScreenNavigationDelegate,
        onDismissed: (() -> Void)?) -> ProfileViewController<ProfileView>
}

protocol AccountCreationViewControllerFactory {
    func makeAccountCreationViewController(
        navigationDelegate: AccountCreationScreenNavigationDelegate,
        onDismissed: (() -> Void)?) -> AccountCreationViewController<AccountCreationView>
}

protocol AccountLoginViewControllerFactory {
    func makeAccountLoginViewController(
        navigationDelegate: AccountLoginScreenNavigationDelegate,
        onDismissed: (() -> Void)?) -> AccountLoginViewController<AccountLoginView>
}

extension ProfileDependencyContainer: ProfileViewControllerFactory {

    @MainActor
    func makeProfileViewController(
        navigationDelegate: ProfileScreenNavigationDelegate,
        onDismissed: (() -> Void)?) -> ProfileViewController<ProfileView> {
        let signinUseCase = SignInUseCase(authenticationRepository: authenticationService)
        let newsLetterUseCase = SubscribeNewsletterUseCase(authenticationService: authenticationService)
        let profileViewModel = ProfileViewModel(
            navigationDelegate: navigationDelegate,
            signinUseCase: signinUseCase,
            subscribeNewsletterUseCase: newsLetterUseCase)
        let profileView = ProfileView(viewModel: profileViewModel)
        let profileViewController = ProfileViewController(view: profileView)
        profileViewController.onDismissed = onDismissed
        return profileViewController
    }
}

extension ProfileDependencyContainer: AccountCreationViewControllerFactory {
    @MainActor
    func makeAccountCreationViewController(
        navigationDelegate: AccountCreationScreenNavigationDelegate,
        onDismissed: (() -> Void)?) -> AccountCreationViewController<AccountCreationView> {
        let accountCreationViewModel = AccountCreationViewModel(
            navigationDelegate: navigationDelegate, oauthService: OAuthClient(consumerKey: "", consumerSecret: ""))
        let accountCreationView = AccountCreationView(viewModel: accountCreationViewModel)
        let accountCreationViewController = AccountCreationViewController(view: accountCreationView)
        accountCreationViewController.onDismissed = onDismissed
        return accountCreationViewController
    }
}

extension ProfileDependencyContainer: AccountLoginViewControllerFactory {
    @MainActor
    func makeAccountLoginViewController(
        navigationDelegate: AccountLoginScreenNavigationDelegate,
        onDismissed: (() -> Void)?) -> AccountLoginViewController<AccountLoginView> {
        let signinUseCase = SignInUseCase(authenticationRepository: authenticationService)
        let accountLoginViewModel = AccountLoginViewModel(
            navigationDelegate: navigationDelegate,
            signinUseCase: signinUseCase)
        let accountLoginView = AccountLoginView(viewModel: accountLoginViewModel)
        let accountLoginViewController = AccountLoginViewController(view: accountLoginView)
        accountLoginViewController.onDismissed = onDismissed
        return accountLoginViewController
    }
}
