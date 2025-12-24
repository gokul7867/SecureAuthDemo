//
//  AuthUseCaseTests.swift
//  SecureAuthDemoTests
//
//  Created by gokul gokul on 24/12/25.
//

import Foundation
import XCTest
@testable import SecureAuthDemo

final class AuthUseCaseTests: XCTestCase {
    
    private var mockKeychain: MockKeychainService!
    private var authUseCase: AuthUseCase!
    private var mockBiometric: MockBiometricService!
    
    override func setUp() {
        super.setUp()
        mockKeychain = MockKeychainService()
        mockBiometric = MockBiometricService()
        authUseCase = AuthUseCase(
            keychainService: mockKeychain,
            biometricService: mockBiometric
        )
    }
    
    override func tearDown() {
        mockKeychain = nil
        authUseCase = nil
        mockBiometric = nil
        super.tearDown()
    }
    
    func test_biometricLogin_success() async {
        mockBiometric.result = .success
        do {
            try await authUseCase.authenticateWithBiometrics()
        } catch {
            XCTFail("Biometric login should succeed")
        }
    }
    
    func test_biometricLogin_failure() async {
        mockBiometric.result = .failure
        do {
            try await authUseCase.authenticateWithBiometrics()
            XCTFail("Expected biometric failure")
        } catch {
            XCTAssertTrue(true)
        }
    }
    
    
    func test_login_savesToken() {
        authUseCase.login()
        let token = mockKeychain.read(key: KeychainKeys.authToken)
        XCTAssertNotNil(token)
    }
    
    func test_logout_deletesToken() {
        mockKeychain.save(
            key: KeychainKeys.authToken,
            value: "token"
        )
        authUseCase.logout()
        XCTAssertNil(
            mockKeychain.read(key: KeychainKeys.authToken)
        )
    }
    
    func test_isLoggedIn_returnsTrue_whenTokenExists() {
        mockKeychain.save(
            key: KeychainKeys.authToken,
            value: "token"
        )
        XCTAssertTrue(authUseCase.isLoggedIn())
    }
    
    func test_isLoggedIn_returnsFalse_whenTokenMissing() {
        XCTAssertFalse(authUseCase.isLoggedIn())
    }
}
