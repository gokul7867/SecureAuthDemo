//
//  KeychainServiceProtocol.swift
//  SecureAuthDemo
//
//  Created by gokul gokul on 24/12/25.
//

import Foundation

protocol KeychainServiceProtocol {
    func save(key: String,value: String)
    func read(key: String) -> String?
    func delete(key: String)
}
