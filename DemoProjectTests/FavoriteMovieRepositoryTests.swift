//
//  FavoriteMovieRepositoryTests.swift
//  DemoProject
//
//  Created by Farrukh on 31/12/2026.
//

@testable import DemoProject
import Testing
import Foundation
import Networking
import FavoriteFeature 
class FavoriteMovieRepositoryTests {
    var mockNetwork = MockNetworkService()
    var defaults = UserDefaults(suiteName: "FavoriteRepoTests-\(UUID().uuidString)")!
    let movie = MovieModel.fixture(id: 1)
    
    
    func makeFravoriteMovieRepositoryImpl() -> FavoriteMovieRepositoryImpl {
       let responseModel = AddToFavoriteMovieModel(success: true, message: "Added")
       mockNetwork.response = responseModel
        return FavoriteMovieRepositoryImpl(apiService: mockNetwork, localService: defaults)
        
    }
    
    @Test func testAPIRequest() async throws {
        
        let sut = self.makeFravoriteMovieRepositoryImpl()
        let _ = try await sut.setFavorite(movie, isFavorite: true, accountID: 42)
        
        #expect(mockNetwork.requests.first!.endPoint == String(format: Constants.addToFavoritePath, 42))
        #expect(mockNetwork.requests.first!.method == HTTPMethod.post)
    }
    
    @Test func testAddedToFavoriteWithSuccessAPI() async throws {
        let sut = self.makeFravoriteMovieRepositoryImpl()
        let _ = try await sut.setFavorite(movie, isFavorite: true, accountID: 42)
        let result = try sut.loadMovies()
        #expect(result == [self.movie])
    }
    
    @Test func testRemoveFromFavoriteWithSuccessAPI() async throws {
        defaults.set(try JSONEncoder().encode(movie), forKey: "local")
        let sut = self.makeFravoriteMovieRepositoryImpl()
        let _ = try await sut.setFavorite(movie, isFavorite: false, accountID: 42)
        #expect(sut.loadMovies() == [])
    }
    
    @Test func testFavoriteWithFailureAPI() async throws {
        let responseModel = AddToFavoriteMovieModel(success: true, message: "Added")
        mockNetwork.error = APIError.networkError
        let sut = await FavoriteMovieRepositoryImpl(apiService: mockNetwork, defaults: defaults)
        
        await #expect(throws: APIError.networkError) {
            let _ = try await sut.setFavorite(movie, isFavorite: false, accountID: 42)
        }
        #expect(sut.loadMovies() == [])
    }
    
    @Test func loadMoive() async throws {
        let sut = self.makeFravoriteMovieRepositoryImpl()
        let _ = try await sut.setFavorite(movie, isFavorite: true, accountID: 42)
        #expect(sut.loadMovies() == [movie])
    }
    
}
