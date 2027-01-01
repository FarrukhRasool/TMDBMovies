//
//  AddToFavouriteAPIRequest.swift
//  FavoriteFeature
//
//  Created by Farrukh on 01/01/2027.
//
import Networking

struct AddToFavouriteAPIRequest: JSONRequestable {
    var queryParams: [String : String]?
    var body: Encodable?
    
    var id: Int
    
    var endPoint: String {
        return "account/\(id)/favorite"
    }
    
    var method: HTTPMethod {
            return .post
    }
}
