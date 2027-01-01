//
//  AddToFavoriteMovieModel.swift
//  DemoProject
//
//  Created by Farrukh on 29/12/2026.
//
import Foundation


public nonisolated struct AddToFavoriteMovieModel: Codable, Sendable {
    let success: Bool
    let message: String
    
    public enum CodingKeys: String, CodingKey {
        case success = "success"
        case message = "status_message"
    }
    
    public init(success: Bool, message: String) {
        self.success = success
        self.message = message
    }
}

struct AddToFavoriteMovieRequestModel: Encodable {
    let mediaType: String
    let mediaId: Int
    let favorite: Bool
    
    enum CodingKeys: String, CodingKey {
        case mediaType = "media_type"
        case mediaId = "media_id"
        case favorite = "favorite"
    }
}
