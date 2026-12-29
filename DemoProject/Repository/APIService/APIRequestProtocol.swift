//
//  ServiceProtocol.swift
//  DemoProject
//
//  Created by Farrukh on 28/12/2026.
//
import Foundation


enum HTTPSMethod : String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = "DELETE"
}


protocol JSONRequestable {
    var endPoint : String { get }
    var method : HTTPSMethod { get }
    var body: Encodable? { get set }
    var queryParams: [String: String]? { get set }
    func getURL() -> URL
    func getURLRequest() throws -> URLRequest
}


extension JSONRequestable {
    var body: Encodable? {
        nil
    }
    
    var queryParams: [String : String]? {
        nil
    }
    
    func getURL() -> URL {
        var url = Constants.baseURL.appending(path: self.endPoint)
        guard let queryParams = self.queryParams?.compactMap({ URLQueryItem(name: $0.key, value: $0.value)})
        else { return url }
        url = url.appending(queryItems: queryParams)
        return url
    }
    
    func getURLRequest() throws -> URLRequest {
        var urlRequest = URLRequest(url: self.getURL())
        urlRequest.httpMethod = method.rawValue
        if let body {
            urlRequest.httpBody = try JSONEncoder().encode(body)
        }
        urlRequest.setValue("Bearer \(Constants.accessToken)", forHTTPHeaderField: "Authorization")
        urlRequest.setValue("application/json", forHTTPHeaderField: "accept")
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        return urlRequest
    }
}


