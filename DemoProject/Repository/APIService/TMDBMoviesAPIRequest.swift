//
//  TMDBMoviesServiceImpl.swift
//  DemoProject
//
//  Created by Farrukh on 28/12/2026.
//
import Foundation


struct ListOfMoviesAPIRequest: JSONRequestable {
    var queryParams: [String : String]?
    var body: Encodable?

    var endPoint: String {
        Constants.dicoverMoviesPath
    }
    
    var method: HTTPSMethod {
       return .get
    }
}


struct AddToFavouriteAPIRequest: JSONRequestable {
    var queryParams: [String : String]?
    var body: Encodable?
    
    var id: Int
    
    var endPoint: String {
        return String(format: Constants.addToFavoritePath, id)
    }
    
    var method: HTTPSMethod {
            return .post
    }
}


struct GetAccountInfoRequest: JSONRequestable {
    var body: Encodable?
    var queryParams: [String : String]?
    
    var endPoint: String {
        Constants.getAccountInfoPath
    }
    
    var method: HTTPSMethod {
        return .get
    }
}


