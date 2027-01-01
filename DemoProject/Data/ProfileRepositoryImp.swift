//
//  ProfileRepositoryImpl.swift
//  DemoProject
//
//  Created by Farrukh on 30/12/2026.
//

import Foundation
import Networking

struct ProfileRepositoryImpl: ProfileRepository {
    private let apiService : NetworkServiceProtocol
    
    init(apiService: NetworkServiceProtocol) {
        self.apiService = apiService
    }
    
    func getAccountInfo() async throws -> ProfileModel {
        let request = GetAccountInfoRequest()
        return try await self.apiService.sendRequest(with: request, responseType: ProfileModel.self)
    }
    
}
