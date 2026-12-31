//
//  ApiError.swift
//  DemoProject
//
//  Created by Farrukh on 29/12/2026.
//

import Foundation

enum HTTPSMethod : String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = "DELETE"
}


enum HTTPSError: Int, LocalizedError {
    case badRequest = 400
    case unAuthorisedAccess = 401
    case notAllowed  = 403
    case invalidURL  = 404
    case serverError = 500
    case unknown = 0
    
    var errorDescription: String? {
        switch self {
        case .badRequest: "bad request"
        case .unAuthorisedAccess: "unauthorised access"
        case .invalidURL: "invalid url"
        case .serverError: "server error"
        case .notAllowed: "not allowed"
        case .unknown: "unknown error"
        }
    }
}


enum APIError: Error, LocalizedError, Equatable {
    case httpError(HTTPSError)
    case decodingError
    case networkError
    case encoddingError
    
    var errorDescription: String? {
        switch self {
        case .decodingError: "failed to decode"
        case .networkError: "network error"
        case .httpError(let error): error.errorDescription
        case .encoddingError : "failed to encode"
        }
    }
    
}

