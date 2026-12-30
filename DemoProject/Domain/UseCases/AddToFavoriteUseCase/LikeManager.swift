//
//  LikeManager.swift
//  DemoProject
//
//  Created by Farrukh on 29/12/2026.
//
import Foundation

@Observable
class LikeManager {
    let request : FaviourateMoviesRepository
    let defaults : UserDefaults
    var favoriteMovies : [MovieModel] = []
    var userSession: UserSession
    
    init(request: FaviourateMoviesRepository, defaults: UserDefaults, userSession: UserSession){
        self.request = request
        self.defaults = defaults
        self.userSession = userSession
        self.favoriteMovies = (try? self.request.getFaviourateMovies()) ?? []
    }
   

    func isFavorite(_ model: MovieModel) -> Bool{
        return favoriteMovies.contains(model)
    }
    
    func toggleLike(_ movie: MovieModel) async throws {
        guard let accountID = self.userSession.id else { return }
        favoriteMovies = try await self.request.setFavorite(movie,
                                                          isFavorite: !isFavorite(movie),
                                                          accountID: accountID)
    }
    
}
