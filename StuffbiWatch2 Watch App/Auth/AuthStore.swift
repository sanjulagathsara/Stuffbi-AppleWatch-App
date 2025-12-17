//
//  AuthStore.swift
//  StuffbiWatch2
//
//  Created by Sanjula Gathsara on 2025-12-18.
//

import SwiftUI
import Foundation
import Combine

// MARK: - AUTH STORE

final class AuthStore: ObservableObject {
    static let shared = AuthStore()
    private let key = "stuffbi_watch_access_token"

    @Published var token: String? {
        didSet {
            if let token {
                UserDefaults.standard.set(token, forKey: key)
            } else {
                UserDefaults.standard.removeObject(forKey: key)
            }
        }
    }

    private init() {
        token = UserDefaults.standard.string(forKey: key)
    }

    var isLoggedIn: Bool { token != nil }

    func logout() {
        token = nil
    }
}

// MARK: - AUTH RESPONSE (MATCHES YOUR JSON)

struct LoginResponse: Codable {
    let accessToken: String
    let user: User

    struct User: Codable {
        let id: Int
        let email: String
        let role: String
    }
}
