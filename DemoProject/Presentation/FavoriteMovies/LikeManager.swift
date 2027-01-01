//
//  LikeManager.swift
//  DemoProject
//
//  Created by Farrukh on 29/12/2026.
//
import Foundation
import FavoriteFeature
import LocalStorage

enum FavoriteError: LocalizedError {
    case notLoggedIn
    var errorDescription: String? { "Please wait until your profile has loaded." }
}

@Observable
class LikeManager {
    let request : FavoriteMoviesRepository
    var favoriteMovies : [MovieModel] = []
    var userSession: UserSession
    var localService: LocalServiceProtocol
    
    init(request: FavoriteMoviesRepository, userSession: UserSession, localService: LocalServiceProtocol){
        self.request = request
        self.userSession = userSession
        self.localService = localService
        self.favoriteMovies = (try? self.localService.load(keyName: LocalStorageKey.favorites.rawValue, type: [MovieModel].self)) ?? []
    }
    
    func isFavorite(_ movie: MovieModel) -> Bool {
        favoriteMovies.contains { $0.id == movie.id }
    }
    
    func toggleLike(_ movie: MovieModel) async throws {
        guard let accountID = userSession.id else { throw FavoriteError.notLoggedIn }
        let result = try await self.request.setFavorite(FavoriteMovieModel(movie),
                                                          isFavorite: !isFavorite(movie),
                                                          accountID: accountID)
        favoriteMovies = result.map({ MovieModel($0)})
    }
    
}
