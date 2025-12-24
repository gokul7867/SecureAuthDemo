//
//  AppDIContainer.swift
//  SecureAuthDemo
//
//  Created by gokul gokul on 24/12/25.
//

import Foundation

final class AppDIContainer {
    
    lazy var biometricService: BiometricServiceProtocol = BiometricService()
    
    lazy var keychainService: KeychainService = {
        return KeychainService()
    }()
    
    lazy var authUseCase: AuthUseCase = {
        return AuthUseCase(
            keychainService: keychainService,
            biometricService: biometricService
        )
    }()
    
}

