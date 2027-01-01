//
//  FetchProfileUseCase.swift
//  DemoProject
//
//  Created by Farrukh on 30/12/2026.
//
import Foundation

struct FetchProfileUseCase {
    let service : ProfileRepository
    let userSessoin: UserSession
    init(service: ProfileRepository, userSession: UserSession) {
        self.service = service
        self.userSessoin = userSession
    }
    
    func getProfileInfo() async throws {
      let profile = try await self.service.getAccountInfo()
      self.userSessoin.id = profile.id
      self.userSessoin.name = profile.username
    }
}
