//
//  MockFavoriteRepository.swift
//  DemoProject
//
//  Created by Farrukh on 31/12/2026.
//

import Testing
@testable import DemoProject
import FavoriteFeature

class MockFavoriteRepository: FavoriteMoviesRepository {
    var store: [MovieModel] = []
    var errorMessage: Error?
    
    init(store: [MovieModel] = [], errorMessage: Error? = nil) {
        self.store = store
        self.errorMessage = errorMessage
    }
    
    func setFavorite(_ movie: FavoriteFeature.FavoriteMovieModel, isFavorite: Bool, accountID: Int) async throws -> [FavoriteFeature.FavoriteMovieModel] {
        if let error = errorMessage { throw error }
        if isFavorite {
            self.store.append(movie)
        } else {
            self.store.removeAll{ $0 == movie }
        }
        return self.store
    }
    
    func loadMovies() throws -> [DemoProject.MovieModel] {
        if let error = errorMessage { throw error }
        else { return self.store }
    }
    
}
