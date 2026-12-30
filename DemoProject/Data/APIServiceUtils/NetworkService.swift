//
//  TDMAPIService.swift
//  DemoProject
//
//  Created by Farrukh on 28/12/2026.
//
import Foundation

struct APIConfiguration {
    let baseURL: URL
    let accessToken: String
}

protocol NetworkServiceProtocol {
    func sendRequest<ResponseModel : Decodable>(with request: JSONRequestable, responseType: ResponseModel.Type) async throws -> ResponseModel
}


nonisolated struct NetworkService: NetworkServiceProtocol {
    let session: URLSession
    let apiConfig : APIConfiguration
    
    init(urlSession: URLSession = URLSession.shared,
         apiConfig: APIConfiguration) {
        self.session = urlSession
        self.apiConfig = apiConfig
    }
    
    func sendRequest<ResponseModel : Decodable>(with request: JSONRequestable, responseType: ResponseModel.Type) async throws -> ResponseModel {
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

