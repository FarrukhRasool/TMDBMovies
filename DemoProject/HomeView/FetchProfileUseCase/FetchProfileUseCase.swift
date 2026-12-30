//
//  FetchProfileUseCase.swift
//  DemoProject
//
//  Created by Farrukh on 30/12/2026.
//

protocol ProfileServiceProtocol {
    func getAccountInfo() async throws -> ProfileModel
}

struct FetchProfileUseCase {
    private var service: ProfileServiceProtocol
    
    init(service: ProfileServiceProtocol) {
        self.service = service
    }
    
    func fetchProfile() async throws  {
        let result = try await self.service.getAccountInfo()
        Profile.shared.name = result.username
        Profile.shared.id = result.id
    }
}
