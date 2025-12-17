//
//  WatchAPI.swift
//  StuffbiWatch2
//
//  Created by Sanjula Gathsara on 2025-12-18.
//
import SwiftUI


// MARK: - NETWORK LAYER

final class WatchAPI {
    static let shared = WatchAPI()
    private let baseURL = "https://apiofstuffbi.sanjulagathsara.com"

    // MARK: Login
    func login(email: String, password: String) async throws {
        let url = URL(string: baseURL + "/auth/login")!
        var req = URLRequest(url: url)
        req.httpMethod = "POST"
        req.setValue("application/json", forHTTPHeaderField: "Content-Type")
        req.httpBody = try JSONEncoder().encode([
            "email": email,
            "password": password
        ])

        print("➡️ LOGIN REQUEST")

        let (data, response) = try await URLSession.shared.data(for: req)
        guard let http = response as? HTTPURLResponse,
              (200...299).contains(http.statusCode) else {
            throw URLError(.userAuthenticationRequired)
        }

        print("⬅️ LOGIN RESPONSE:", String(data: data, encoding: .utf8) ?? "")
        let decoded = try JSONDecoder().decode(LoginResponse.self, from: data)
        AuthStore.shared.token = decoded.accessToken
        print("🔐 Logged in as:", decoded.user.email)
    }

    // MARK: Authenticated GET
    private func authedGet(url: URL) -> URLRequest {
        var req = URLRequest(url: url)
        req.httpMethod = "GET"
        req.setValue("application/json", forHTTPHeaderField: "Accept")
        if let token = AuthStore.shared.token {
            req.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }
        return req
    }

    private func fetch<T: Decodable>(_ type: T.Type, url: URL) async throws -> T {
        let req = authedGet(url: url)
        print("➡️ GET:", url.absoluteString)

        let (data, response) = try await URLSession.shared.data(for: req)
        guard let http = response as? HTTPURLResponse,
              (200...299).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }

        print("⬅️ RESPONSE:", String(data: data, encoding: .utf8) ?? "")
        return try JSONDecoder().decode(T.self, from: data)
    }

    func getBundles() async throws -> [BundleModel] {
        let url = URL(string: baseURL + "/bundles")!
        return try await fetch([BundleModel].self, url: url)
    }

    func getItems(bundleId: Int) async throws -> [ItemModel] {
        var comps = URLComponents(string: baseURL + "/items")!
        comps.queryItems = [URLQueryItem(name: "bundle_id", value: "\(bundleId)")]
        return try await fetch([ItemModel].self, url: comps.url!)
    }
}
