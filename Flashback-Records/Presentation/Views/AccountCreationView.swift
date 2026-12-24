//
//  AccountCreationView.swift
//  Flashback-Records
//
//  Created by Matthew Lock on 26/06/2026.
//

import SwiftUI
import OAuthSwift

class MockAccountCreationScreenNavigationDelegate: AccountCreationScreenNavigationDelegate {
    func returnToProfileScreen() {}
    func navigateToLoginScreen() {}
}

class MockOAuthService: OAuthService {
    
    func authorize() async throws -> OAuthCredentials {
        OAuthCredentials(
            consumerKey: "mock-consumer-key",
            consumerSecret: "mock-consumer-secret",
            oauthToken: "mock-token",
            oauthTokenSecret: "mock-token-secret"
        )
    }
    
    func makeAuthenticatedRequest(
        url: URL,
        method: OAuthSwiftHTTPRequest.Method,
        credentials: OAuthCredentials,
        parameters: [String: Any],
        headers: [String: String]
    ) async throws -> Data {
        Data()
    }
    
    func getConfiguredClient(credentials: OAuthCredentials) -> OAuth1Swift {
        OAuth1Swift(
            consumerKey: credentials.consumerKey,
            consumerSecret: credentials.consumerSecret
        )
    }
    
    func handleCallback(url: URL) {}
    
    func appDidBecomeActive() {}
    
    func appDidEnterBackground() {}
}

struct AccountCreationView: View {
    var viewModel: AccountCreationViewModel
    
    var body: some View {
        HStack {
            Button {
                viewModel.didTappedBack()
            } label: {
                Image(systemName: "arrowshape.backward.circle.fill")
                    .foregroundStyle(Color.black)
                    .font(.appTitle)
            }
            Spacer()
            Text("Create Account")
                .font(.appTitle)
                .padding(.trailing, 16)
            Spacer()
        }
        .padding(.horizontal, 16)
        
        HStack(spacing: 0) {
            Spacer()
            Text("Already a member?")
                .font(.appSubtitle)
            Button {
                viewModel.didTappedSignIn()
            } label: {
                Text("Log in")
                    .font(.appSubtitle)
                    .foregroundStyle(Color.primary)
                    .underline(true)
            }
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 32)
        
        Spacer()
        
        VStack(spacing: 16) {
            HStack {
            }
            .padding(16)
            
            Spacer()
            Spacer()
        }
    }
}

#Preview {
    AccountCreationView(
        viewModel: AccountCreationViewModel(
            navigationDelegate: MockAccountCreationScreenNavigationDelegate(),
            oauthService: MockOAuthService()
        )
    )
}
