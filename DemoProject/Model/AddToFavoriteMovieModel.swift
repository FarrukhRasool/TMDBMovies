//
//  AddToFavoriteMovieModel.swift
//  DemoProject
//
//  Created by Farrukh on 29/12/2026.
//
import Foundation


struct AddToFavoriteMovieModel: Codable {
//    let success: Bool
//    let statusCode: Int
    let message: String
    
    enum CodingKeys: String, CodingKey {
//        case success = "success"
//        case statusCode = "status_code"
        case message = "status_message"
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
