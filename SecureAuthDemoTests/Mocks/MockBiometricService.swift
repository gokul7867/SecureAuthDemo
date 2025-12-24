//
//  MockBiometricService.swift
//  SecureAuthDemoTests
//
//  Created by gokul gokul on 24/12/25.
//

import Foundation
@testable import SecureAuthDemo

final class MockBiometricService: BiometricServiceProtocol {
    
    enum ResultType {
        case success
        case failure
    }
    
    var result: ResultType = .success
    
    func authenticateUser() async throws {
        switch result {
        case .success:
            return
        case .failure:
            throw NSError(domain: "Biometric failed", code: -1)
        }
    }
}
