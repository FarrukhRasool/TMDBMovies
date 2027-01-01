//
//  MockProfileRepository.swift
//  DemoProject
//
//  Created by Farrukh on 31/12/2026.
//
@testable import DemoProject
import Testing

final class MockProfileRepository: ProfileRepository {
    var profileToReturn = ProfileModel(username: "test", id: 1)
    var errorToThrow: (any Error)?

    func getAccountInfo() async throws -> ProfileModel {
        if let errorToThrow { throw errorToThrow }
        return profileToReturn
    }
}
