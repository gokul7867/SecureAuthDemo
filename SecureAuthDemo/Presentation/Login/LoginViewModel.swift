//
//  LoginViewModel.swift
//  SecureAuthDemo
//
//  Created by gokul gokul on 24/12/25.
//

import Foundation
import LocalAuthentication

final class LoginViewModel {
    
    private let authUseCase: AuthUseCase
    
    var onLoginSuccess: (() -> Void)?
    var onLoginFailure: ((String) -> Void)?
    var showBiometricButton: ((Bool) -> Void)?
    
    init(authUseCase: AuthUseCase) {
        self.authUseCase = authUseCase
    }
    
    func checkBiometricAvailability() {
        let context = LAContext()
        var error: NSError?
        let canEvaluate = context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error)
        let hasToken = authUseCase.isLoggedIn()
        showBiometricButton?(hasToken&&canEvaluate)
    }
    
    func login(email: String, password: String) {
        guard
            !email.isEmpty,
            !password.isEmpty
        else {
            onLoginFailure?("Email and Password Required.")
            return
        }
        authUseCase.login()
        onLoginSuccess?()
    }
    
    @MainActor
    func authenticateWithBioMetric() async {
        do {
            try await authUseCase.authenticateWithBiometrics()
            onLoginSuccess?()
        } catch {
            onLoginFailure?(error.localizedDescription)
        }
    }
    
}
