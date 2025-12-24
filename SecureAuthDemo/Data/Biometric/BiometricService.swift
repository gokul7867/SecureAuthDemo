//
//  BiometricService.swift
//  SecureAuthDemo
//
//  Created by gokul gokul on 24/12/25.
//
import LocalAuthentication
import Foundation

final class BiometricService: BiometricServiceProtocol {
    func authenticateUser() async throws {
        try await withCheckedThrowingContinuation { continuation in
            let context = LAContext()
            var error: NSError?
            if context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics,error: &error){
                let reason = "Authenticate to access your account"
                context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics,localizedReason: reason) { success, authError in
                    if success {
                        continuation.resume()
                    }else{
                        continuation.resume(throwing: authError ?? NSError(domain: "Biometric failed", code: -1))
                    }
                }
            }else{
                continuation.resume(throwing: error ?? NSError(domain: "Biometric unavailable", code: -2))
            }
        }
    }
}
