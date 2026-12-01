//
//  DependencyContainer.swift
//  Flashback-Records
//
//  Created by Matthew Lock on 03/03/2025.
//

final class DependencyContainer {
    
    // MARK: - Shared Instance
    
    static let shared = DependencyContainer()
    
    // MARK: - Services
    
    lazy var oauthService: OAuthService = {
        return OAuthService(
            consumerKey: DiscogsConfig.consumerKey,
            consumerSecret: DiscogsConfig.consumerSecret,
            callbackURL: DiscogsConfig.callbackURL
        )
    }()
    
    lazy var keychainManager: KeychainManager = {
        return .shared
    }()
    
    // MARK: - API Clients
    
    lazy var discogsAPIClient: DiscogsAPIClient = {
        return DiscogsAPIClient(oauthService: oauthService)
    }()
    
    // MARK: - Repositories
    
    lazy var discogsRepository: DiscogsRepository = {
        return DiscogsRepositoryImpl(
            client: discogsAPIClient,
            keychainManager: keychainManager
        )
    }()
    
    lazy var authenticationRepository: AuthenticationRepository = {
        return AuthenticationRepositoryImpl(apiClient: NetworkClient.shared)
    }()
}

