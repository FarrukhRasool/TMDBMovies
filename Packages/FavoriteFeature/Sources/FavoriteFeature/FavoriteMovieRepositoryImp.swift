//
//  FavoriteMovieRepositoryImpl.swift
//  DemoProject
//
//  Created by Farrukh on 30/12/2026.
//

import Foundation
import Networking
import LocalStorage

public struct FavoriteMovieRepositoryImpl: FavoriteMoviesRepository {
    private let apiService : NetworkServiceProtocol
    private let localService: LocalServiceProtocol
    
    public init(apiService: NetworkServiceProtocol, localService: LocalServiceProtocol) {
        self.apiService = apiService
        self.localService  = localService
    }
    
    
    public func setFavorite(_ movie: FavoriteMovieModel, isFavorite: Bool, accountID: Int) async throws -> [FavoriteMovieModel] {
        var request = AddToFavouriteAPIRequest(id: accountID)
        request.body = AddToFavoriteMovieRequestModel(mediaType: "movie", mediaId: movie.id, favorite: isFavorite)
        _ = try await apiService.sendRequest(with: request, responseType: AddToFavoriteMovieModel.self)

        var movies = try loadMovies()
        if isFavorite { movies.append(movie) } else { movies.removeAll { $0 == movie } }
        try self.localService.save(keyName: LocalStorageKey.favorites.rawValue, model: movies)
        return movies
    }
    
   
    func loadMovies() throws -> [FavoriteMovieModel] {
        guard let movies = try? self.localService.load(keyName: LocalStorageKey.favorites.rawValue, type: [FavoriteMovieModel].self) else {
            return []
        }
        return movies
    }
}
