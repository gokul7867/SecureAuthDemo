//
//  LoginViewModelTests.swift
//  SecureAuthDemoTests
//
//  Created by gokul gokul on 24/12/25.
//

import Foundation
import XCTest
@testable import SecureAuthDemo

final class LoginViewModelTests: XCTestCase {
    
    private var viewModel: LoginViewModel!
    private var authUseCase: AuthUseCase!
    private var mockKeychain: MockKeychainService!
    private var mockBiometric: MockBiometricService!
    
    override func setUp() {
        super.setUp()
        mockBiometric = MockBiometricService()
        mockKeychain = MockKeychainService()
        authUseCase = AuthUseCase(
            keychainService: mockKeychain,
            biometricService: mockBiometric
        )
        viewModel = LoginViewModel(authUseCase: authUseCase)
    }
    
    override func tearDown() {
        viewModel = nil
        authUseCase = nil
        mockKeychain = nil
        super.tearDown()
    }
    
    @MainActor
    func test_viewModel_biometricLogin_success() async {
        let expectation = expectation(description: "Login success")
        viewModel.onLoginSuccess = {
            expectation.fulfill()
        }
        await viewModel.authenticateWithBioMetric()
        await fulfillment(of: [expectation], timeout: 1)
    }
    
    @MainActor
    func test_viewModel_biometricLogin_failure() async {
        let expectation = expectation(description: "Login failure")
        mockBiometric.result = .failure
        viewModel.onLoginFailure = { _ in
            expectation.fulfill()
        }
        await viewModel.authenticateWithBioMetric()
        await fulfillment(of: [expectation], timeout: 1)
    }
    
    func test_loginSuccess_callsSuccessClosure() {
        let expectation = XCTestExpectation(description: "Login Success Called")
        viewModel.onLoginSuccess = {
            expectation.fulfill()
        }
        viewModel.login(
            email: "gokul",
            password: "nice"
        )
        wait(for: [expectation], timeout: 1)
    }
    
    func test_loginFailure_whenEmailIsEmpty() {
        var errorMessage: String?
        viewModel.onLoginFailure = { message in
            errorMessage = message
        }
        viewModel.login(
            email: "",
            password: "123"
        )
        XCTAssertEqual(errorMessage, "Email and Password Required.")
    }
    
}

