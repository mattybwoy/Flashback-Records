//
//  DiscogsAPIClient.swift
//  Flashback-Records
//

import Foundation

final class DiscogsAPIClient {

    private let baseURL = "https://api.discogs.com"
    private let userAgent = "FlashbackRecords/1.0 +https://github.com/matthewlock/Flashback-Records"
    private let oauthService: OAuthService
    
    // MARK: - Initialization
    
    init(oauthService: OAuthService) {
        self.oauthService = oauthService
    }
    
    // MARK: - API Methods

    func fetchRelease(id: Int, credentials: OAuthCredentials) async throws -> DiscogsRelease {
        guard let url = URL(string: "\(baseURL)/releases/\(id)") else {
            throw NetworkError.invalidData
        }

        // Use OAuthService to make an authenticated request
        let data = try await oauthService.makeAuthenticatedRequest(
            url: url,
            method: .GET,
            credentials: credentials,
            parameters: [:],
            headers: ["User-Agent": userAgent]
        )

        do {
            return try JSONDecoder().decode(DiscogsRelease.self, from: data)
        } catch {
            throw NetworkError.decodingError
        }
    }
    
    func fetchIdentity(credentials: OAuthCredentials) async throws -> DiscogsIdentity {
        guard let url = URL(string: "\(baseURL)/oauth/identity") else {
            throw NetworkError.invalidData
        }
        
        let data = try await oauthService.makeAuthenticatedRequest(
            url: url,
            method: .GET,
            credentials: credentials,
            parameters: [:],
            headers: ["User-Agent": userAgent]
        )
        
        do {
            return try JSONDecoder().decode(DiscogsIdentity.self, from: data)
        } catch {
            throw NetworkError.decodingError
        }
    }
}
