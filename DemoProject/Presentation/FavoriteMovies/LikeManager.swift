//
//  LikeManager.swift
//  DemoProject
//
//  Created by Farrukh on 29/12/2026.
//
import Foundation

enum FavoriteError: LocalizedError {
    case notLoggedIn
    var errorDescription: String? { "Please wait until your profile has loaded." }
}

@Observable
class LikeManager {
    let request : FavoriteMoviesRepository
    var favoriteMovies : [MovieModel] = []
    var userSession: UserSession
    
    init(request: FavoriteMoviesRepository, userSession: UserSession){
        self.request = request
        self.userSession = userSession
        self.favoriteMovies = (try? self.request.loadMovies()) ?? []
    }
   

    func isFavorite(_ model: MovieModel) -> Bool{
        return favoriteMovies.contains(model)
    }
    
    func toggleLike(_ movie: MovieModel) async throws {
        guard let accountID = userSession.id else { throw FavoriteError.notLoggedIn }
        favoriteMovies = try await self.request.setFavorite(movie,
                                                          isFavorite: !isFavorite(movie),
                                                          accountID: accountID)
    }
    
}
