//
//  TDMAPIService.swift
//  DemoProject
//
//  Created by Farrukh on 28/12/2026.
//
import Foundation

protocol NetworkServiceProtocol {
    func sendRequest<ResponseModel : Decodable>(with request: URLRequest, responseType: ResponseModel.Type) async throws -> ResponseModel
}


nonisolated struct NetworkService: NetworkServiceProtocol {
    func sendRequest<ResponseModel : Decodable>(with request: URLRequest, responseType: ResponseModel.Type) async throws -> ResponseModel {
        
        let (data, response) = try await URLSession.shared.data(for: request)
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

