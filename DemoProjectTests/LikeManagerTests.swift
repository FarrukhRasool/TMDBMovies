//
//  LikeManagerTests.swift
//  DemoProject
//
//  Created by Farrukh on 31/12/2026.
//

import Testing
@testable import DemoProject
import Networking

@MainActor
struct LikeManagerTests {
    @Test func toggleLikeAddsMovieWhenLoggedIn() async throws {
        // Arrange
        let session = UserSession(id: 42)
        let manager = LikeManager(request: MockFavoriteRepository(), userSession: session)
        // Act
        try await manager.toggleLike(.fixture(id: 1))
        // Assert
        #expect(manager.isFavorite(.fixture(id: 1)))
    }
    
    @Test func toggleMovieWithOutSessionIDErrorThrow() async {
        // Arrange
        let user = UserSession()
        let manager = LikeManager(request: MockFavoriteRepository(), userSession: user)
        
        // Act + Assert
        await #expect(throws: FavoriteError.notLoggedIn) {
            try await manager.toggleLike(MovieModel.fixture(id: 1))
        }
        
        // Act
        #expect(manager.favoriteMovies.isEmpty)
    }
    
    @Test func toggleMovieRemoveAlreadyInFavorite() async throws {
        let session = UserSession(id: 42)
        let movie = MovieModel.fixture(id: 1)
        let store = [movie]
        let manager = LikeManager(request: MockFavoriteRepository(store: store),userSession: session)
        
        try await manager.toggleLike(movie)
        
        #expect(!manager.isFavorite(movie))
    }
    
    @Test func toggleMovieGotFailedWithAPIError() async throws {
        let session = UserSession(id: 42)
        let error = APIError.decodingError
        let manager = LikeManager(request: MockFavoriteRepository(errorMessage: error),userSession: session)
        
        await #expect(throws: APIError.self) {
            try await manager.toggleLike(MovieModel.fixture(id: 1))
        }
        
        #expect(manager.favoriteMovies.isEmpty)
        
    }
}
