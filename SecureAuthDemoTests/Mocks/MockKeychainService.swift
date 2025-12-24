//
//  MockKeychainService.swift
//  SecureAuthDemoTests
//
//  Created by gokul gokul on 24/12/25.
//

import Foundation
@testable import SecureAuthDemo

final class MockKeychainService: KeychainServiceProtocol {
    
    private var storage: [String: String] = [:]
    
    func save(key: String, value: String) {
        storage[key] = value
    }
    
    func read(key: String) -> String? {
        return storage[key]
    }
    
    func delete(key: String) {
        storage.removeValue(forKey: key)
    }
    
    
}
