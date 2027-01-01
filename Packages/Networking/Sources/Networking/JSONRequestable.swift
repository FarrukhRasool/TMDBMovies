//
//  JSONRequestable.swift
//  DemoProject
//
//  Created by Farrukh on 28/12/2026.
//
import Foundation

public protocol JSONRequestable {
    var endPoint : String { get }
    var method : HTTPMethod { get }
    var body: Encodable? { get set }
    var queryParams: [String: String]? { get set }
    func getURL(baseURL: URL) -> URL
    func getURLRequest(baseURL: URL ,accessToken: String) throws -> URLRequest
}


public extension JSONRequestable {
    var body: Encodable? {
        nil
    }
    
    var queryParams: [String : String]? {
        nil
    }
    
    func getURL(baseURL: URL) -> URL {
        var url = baseURL.appending(path: self.endPoint)
        guard let queryParams = self.queryParams?.compactMap({ URLQueryItem(name: $0.key, value: $0.value)})
        else { return url }
        url = url.appending(queryItems: queryParams)
        return url
    }
    
    func getURLRequest(baseURL: URL, accessToken: String) throws -> URLRequest {
        var urlRequest = URLRequest(url: self.getURL(baseURL: baseURL))
        urlRequest.httpMethod = method.rawValue
        if let body {
            urlRequest.httpBody = try JSONEncoder().encode(body)
        }
        urlRequest.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        urlRequest.setValue("application/json", forHTTPHeaderField: "accept")
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        return urlRequest
    }
}


