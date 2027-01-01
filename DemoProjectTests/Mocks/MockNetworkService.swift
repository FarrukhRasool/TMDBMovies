//
//  MockNetworkService.swift
//  DemoProject
//
//  Created by Farrukh on 31/12/2026.
//
import Testing
@testable import DemoProject
import Networking

nonisolated class MockNetworkService: NetworkServiceProtocol {
    var response: Decodable?
    var error: APIError?
    private(set) var requests : [JSONRequestable] = []
    
    func sendRequest<ResponseModel>(with request: any Networking.JSONRequestable, responseType: ResponseModel.Type) async throws -> ResponseModel where ResponseModel : Decodable {
        requests.append(request)
        if let errorMessage = error { throw errorMessage }
        guard let responsetype = response as? ResponseModel else {
            fatalError("Type miss match")
        }
        
        return responsetype
    }
    
    
}
