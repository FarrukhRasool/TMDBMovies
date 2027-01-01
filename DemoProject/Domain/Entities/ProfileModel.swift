//
//  ProfileModel.swift
//  DemoProject
//
//  Created by Farrukh on 29/12/2026.
//

nonisolated struct ProfileModel: Codable, Sendable {
    let username: String
    let id: Int
    
    enum CodingKeys: String, CodingKey {
        case id = "id"
        case username = "username"
    }
}
