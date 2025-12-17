//
//  BundleModel.swift
//  StuffbiWatch2
//
//  Created by Sanjula Gathsara on 2025-12-18.
//


// MARK: - MODELS

struct BundleModel: Identifiable, Codable {
    let id: Int
    let userId: Int?
    let title: String
    let subtitle: String?
    let imageURL: String?
    let createdAt: String?
    let updatedAt: String?
    let clientId: String?

    enum CodingKeys: String, CodingKey {
        case id
        case userId = "user_id"
        case title
        case subtitle
        case imageURL = "image_url"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case clientId = "client_id"
    }
}