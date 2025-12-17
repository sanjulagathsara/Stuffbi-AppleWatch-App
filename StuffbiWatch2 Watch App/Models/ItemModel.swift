//
//  ItemModel.swift
//  StuffbiWatch2
//
//  Created by Sanjula Gathsara on 2025-12-18.
//


struct ItemModel: Identifiable, Codable {
    let id: Int
    let userId: Int?
    let bundleId: Int
    let name: String
    let subtitle: String?
    let imageURL: String?
    let createdAt: String?
    let updatedAt: String?
    let clientId: String?
    let bundleTitle: String?

    enum CodingKeys: String, CodingKey {
        case id
        case userId = "user_id"
        case bundleId = "bundle_id"
        case name
        case subtitle
        case imageURL = "image_url"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case clientId = "client_id"
        case bundleTitle = "bundle_title"
    }
}