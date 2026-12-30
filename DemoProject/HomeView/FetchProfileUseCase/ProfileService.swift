//
//  ProfileService.swift
//  DemoProject
//
//  Created by Farrukh on 30/12/2026.
//

import Foundation

struct ProfileService : ProfileServiceProtocol {
    var endPoint: String
    var accessToken: String
    var session: URLSession
    
    init(endPoint: String, accessToken: String, session: URLSession = URLSession.shared) {
        self.endPoint = endPoint
        self.accessToken = accessToken
        self.session = session
    }
    
    func getAccountInfo() async throws -> ProfileModel {
        let url = Constants.baseURL.appending(path: Constants.getAccountInfoPath)
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = HTTPSMethod.get.rawValue
        
        urlRequest.setValue("Bearer \(Constants.accessToken)", forHTTPHeaderField: "Authorization")
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-type")
        urlRequest.setValue("applicaiton/json", forHTTPHeaderField: "Accept")
        
        let (data, response) = try await session.data(for: urlRequest)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.networkError
        }
        
        guard httpResponse.statusCode == 200 else {
            throw APIError.httpError(HTTPSError(rawValue: httpResponse.statusCode) ?? .unknown)
        }
        
        do {
            let result = try JSONDecoder().decode(ProfileModel.self, from: data)
            return result
        } catch {
            throw APIError.decodingError
        }
    }
}
