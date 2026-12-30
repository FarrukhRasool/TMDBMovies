//
//  ProfileModel.swift
//  DemoProject
//
//  Created by Farrukh on 29/12/2026.
//

struct ProfileModel: Codable {
    let username: String
    let id: Int
    
    enum CodingKeys: String, CodingKey {
        case id = "id"
        case username = "username"
    }
}
