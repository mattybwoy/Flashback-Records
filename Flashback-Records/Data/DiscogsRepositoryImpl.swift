//
//  DiscogsRepositoryImpl.swift
//  Flashback-Records
//

final class DiscogsRepositoryImpl: DiscogsRepository {

    private let client: DiscogsAPIClient
    private let keychainManager: KeychainManager

    init(client: DiscogsAPIClient, keychainManager: KeychainManager = .shared) {
        self.client = client
        self.keychainManager = keychainManager
    }

    func fetchRelease(id: Int) async throws -> DiscogsRelease {
        // Load credentials from Keychain
        guard let credentials = try keychainManager.loadCredentials() else {
            throw DiscogsError.notAuthenticated
        }
        
        return try await client.fetchRelease(id: id, credentials: credentials)
    }
}

// MARK: - Discogs Error

enum DiscogsError: Error {
    case notAuthenticated
    
    var errorDescription: String? {
        switch self {
        case .notAuthenticated:
            return "User must be authenticated to access Discogs API"
        }
    }
}

