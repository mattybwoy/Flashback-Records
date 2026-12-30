//
//  ProfileView.swift
//  Flashback-Records
//
//  Created by Matthew Lock on 09/08/2025.
//

import SwiftUI
import OAuthSwift

class MockAuthenticationRepository: AuthenticationRepository {
    func signin() async throws -> User {
        .init(id: 1, username: "Tom")
    }
    
    func restoreUser() async throws -> User? {
        nil
    }
    
    func signout() {
    }
}

class MockProfileScreenNavigationDelegate: ProfileScreenNavigationDelegate {
    func signupTapped() {}
    func signinTapped() {}
}

struct ProfileView: View {
    
    @State private var email: String = ""
    @State private var subscribeAlertIsPresented: Bool = false
    
    var viewModel: ProfileViewModel
    
    var body: some View {
#if DEBUG
        OAuthDebugButton()
#endif
        
        Image("Flashback Records LogoBlackBG")
            .resizable()
            .frame(width: 180, height: 100)
            .padding(.bottom, 40)
        
        VStack(spacing: 12) {
            Button {
                viewModel.signinTapped()
            } label: {
                Text("SIGN IN")
                    .font(.appBody)
                    .foregroundStyle(.black)
            }
            .padding(.horizontal, 36)
            .padding(.vertical, 16)
            .overlay(Rectangle()
                .stroke(Color.black, lineWidth: 4))
            .padding(.vertical, 8)
            
            Button {
                viewModel.signupTapped()
            } label: {
                Text("SIGN UP")
                    .font(.appBody)
                    .foregroundStyle(.black)
            }
            .padding(.horizontal, 36)
            .padding(.vertical, 14)
            .overlay(Rectangle()
                .stroke(Color.black, lineWidth: 4))
            .padding(.vertical, 8)
        }
        
        VStack(spacing: 12) {
            Text("Subscribe to our newsletter")
                .font(.appTitle)
            
            Text("Be the first to know about new collections and receive email-only discounts.")
                .font(.appBody)
                .frame(maxWidth: .infinity)
                .multilineTextAlignment(.center)
                .lineLimit(nil)
            
            TextField("Email", text: $email)
                .font(.appBody)
                .padding(.horizontal, 36)
                .padding(.vertical, 14)
                .overlay(Rectangle()
                    .stroke(Color.black, lineWidth: 4))
                .keyboardType(.emailAddress)
            
            Button {
                if email.isEmpty { subscribeAlertIsPresented = true }
                Task {
                    do {
                        try await viewModel.subscribeToNewsletter(email: $email.wrappedValue)
                    } catch {
                        subscribeAlertIsPresented = true
                        print("Error subscribing to newsletter")
                    }
                }
            } label: {
                Text("SUBSCRIBE")
                    .font(.appBody)
                    .foregroundStyle(.black)
            }
            .padding(.horizontal, 36)
            .padding(.vertical, 14)
            .overlay(Rectangle()
                .stroke(Color.black, lineWidth: 4))
            .padding(.vertical, 8)
            .alert("Error", isPresented: $subscribeAlertIsPresented) {
                Button("OK", role: .cancel) {}
            } message: {
                Text("Please enter a valid email address")
            }
        }
        .padding(20)
        
        VStack(spacing: 4) {
            Link("Privacy Policy", destination: URL(string: .privacyURL)!)
                .font(.appBody)
                .foregroundStyle(.black)
            Link("Returns Policy", destination: URL(string: .returnsURL)!)
                .font(.appBody)
                .foregroundStyle(.black)
            Link("Shipping Policy", destination: URL(string: .shippingURL)!)
                .font(.appBody)
                .foregroundStyle(.black)
            Link("Contact Us", destination: URL(string: .contactURL)!)
                .font(.appBody)
                .foregroundStyle(.black)
            Link("About Us", destination: URL(string: .aboutURL)!)
                .font(.appBody)
                .foregroundStyle(.black)
        }
    }
}

#if DEBUG
struct OAuthDebugButton: View {
    @State private var status = "Not started"
    
    var body: some View {
        VStack {
            Button("Test Discogs login") {
                Task {
                    status = "Waiting..."
                    do {
                        _ = try await DependencyContainer.shared.oauthService.authorize()
                        status = "Success"
                    } catch AuthenticationError.cancelled {
                        status = "Cancelled"
                    } catch {
                        status = "Failed: \(error.localizedDescription)"
                    }
                }
            }
            Text(status)
        }
    }
}
#endif

 #Preview {
    ProfileView(
        viewModel: ProfileViewModel(
            navigationDelegate: MockProfileScreenNavigationDelegate(),
            signinUseCase: .init(authenticationRepository: MockAuthenticationRepository()),
            subscribeNewsletterUseCase: SubscribeNewsletterUseCase(
                authenticationService: MockAuthenticationRepository())
        )
    )
 }
