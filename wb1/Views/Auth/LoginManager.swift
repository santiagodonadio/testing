//
//  LoginManager.swift
//  wb1
//
//  Created by Santiago Donadio on 12/1/25.
//

import SwiftUI
import Security
import Combine

class LoginManager: ObservableObject {
    @Published var isLoggedIn: Bool = false

    private let key = "loginToken"

    init() {
        self.isLoggedIn = loadToken() != nil
    }

    func login() {
        saveToken("SOME_TOKEN")
        isLoggedIn = true
    }

    func logout() {
        deleteToken()
        isLoggedIn = false
    }
}

// MARK: - Keychain Methods
extension LoginManager {

    private func saveToken(_ token: String) {
        let data = token.data(using: .utf8)!
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key,
            kSecValueData as String: data
        ]

        SecItemAdd(query as CFDictionary, nil)
    }

    private func loadToken() -> String? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]

        var result: AnyObject?
        SecItemCopyMatching(query as CFDictionary, &result)

        if let data = result as? Data {
            return String(decoding: data, as: UTF8.self)
        }
        return nil
    }

    private func deleteToken() {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key
        ]

        SecItemDelete(query as CFDictionary)
    }
}

