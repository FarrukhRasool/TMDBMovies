//
//  TDMAPIService.swift
//  DemoProject
//
//  Created by Farrukh on 28/12/2026.
//
import Foundation


public protocol HTTPSession: Sendable {
    func data(for request: URLRequest) async throws -> (Data, URLResponse)
}

extension URLSession: HTTPSession { }

public protocol NetworkServiceProtocol {
    func sendRequest<ResponseModel : Decodable & Sendable>(with request: JSONRequestable, responseType: ResponseModel.Type) async throws -> ResponseModel
}


public nonisolated struct NetworkService: NetworkServiceProtocol {
    let session: HTTPSession
    let apiConfig : NetworkConfiguration
    
    public init(urlSession: HTTPSession = URLSession.shared,
         apiConfig: NetworkConfiguration) {
        self.session = urlSession
        self.apiConfig = apiConfig
    }
    
    public func sendRequest<ResponseModel : Decodable & Sendable>(with request: JSONRequestable, responseType: ResponseModel.Type) async throws -> ResponseModel {
        let urlRequest = try request.getURLRequest(baseURL: self.apiConfig.baseURL, accessToken: self.apiConfig.accessToken)
        let (data, response) = try await self.session.data(for: urlRequest)
        guard let http = response as? HTTPURLResponse else {
            throw APIError.networkError
        }
        
        guard [200, 201].contains(http.statusCode)  else {
            throw APIError.httpError(HTTPSError(rawValue: http.statusCode) ?? .unknown)
        }
        
        do {
            let result = try JSONDecoder().decode(responseType.self, from: data)
            return result
        } catch {
            throw APIError.decodingError
        }
    }
    
}

