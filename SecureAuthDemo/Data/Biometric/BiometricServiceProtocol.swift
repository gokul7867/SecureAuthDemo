//
//  BiometricServiceProtocol.swift
//  SecureAuthDemo
//
//  Created by gokul gokul on 24/12/25.
//

import Foundation

protocol BiometricServiceProtocol {
    func authenticateUser() async throws
}
