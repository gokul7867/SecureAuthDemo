//
//  AuthUseCase.swift
//  SecureAuthDemo
//
//  Created by gokul gokul on 24/12/25.
//

import Foundation

final class AuthUseCase {
    
    private let keychainService: KeychainServiceProtocol
    private let biometricService: BiometricServiceProtocol
    
    init(
        keychainService: KeychainServiceProtocol,
        biometricService: BiometricServiceProtocol
    ) {
        self.keychainService = keychainService
        self.biometricService = biometricService
    }
    
    func authenticateWithBiometrics() async throws {
        try await biometricService.authenticateUser()
    }
    
    func login(){
        let token = "dummy_auth_token_123"
        keychainService.save(key: KeychainKeys.authToken, value: token)
    }
    
    func logout() {
        keychainService.delete(key: KeychainKeys.authToken)
    }
    
    func isLoggedIn() -> Bool {
        return keychainService.read(key: KeychainKeys.authToken) != nil
    }
    
    func getAuthToken() -> String? {
        return keychainService.read(key: KeychainKeys.authToken)
    }
}
