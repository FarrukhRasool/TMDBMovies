//
//  AddToFavoriteMovieRepositoryImp.swift
//  DemoProject
//
//  Created by Farrukh on 30/12/2026.
//

import Foundation

struct FavoriteMovieRepositoryImp: FaviourateMoviesRepository {
    private let apiService : NetworkServiceProtocol
    private let defaults: UserDefaults
    let dataKey = "favoriteMovies"
    
    init(apiService: NetworkServiceProtocol, defaults: UserDefaults) {
        self.apiService = apiService
        self.defaults = defaults
    }
    
    
    func setFavorite(_ movie: MovieModel, isFavorite: Bool, accountID: Int) async throws -> [MovieModel] {
        var request = AddToFavouriteAPIRequest(id: accountID)
        request.body = AddToFavoriteMovieRequestModel(mediaType: "movie", mediaId: movie.id, favorite: isFavorite)
        _ = try await apiService.sendRequest(with: request, responseType: AddToFavoriteMovieModel.self)

        var movies = try getFaviourateMovies()
        if isFavorite { movies.append(movie) } else { movies.removeAll { $0 == movie } }
        defaults.set(try JSONEncoder().encode(movies), forKey: dataKey)
        return movies
    }
    
   
    func getFaviourateMovies() throws -> [MovieModel] {
        guard let data = self.defaults.data(forKey: self.dataKey) else {
            return []
        }
        do {
            let movies = try JSONDecoder().decode([MovieModel].self, from: data)
            return movies
        } catch {
            throw APIError.decodingError
        }
    }
    
    func saveFaviourateMovies(movies: [MovieModel], key: String) throws {
        do {
            let data = try JSONEncoder().encode(movies)
            self.defaults.set(data, forKey: key)
        } catch {
            throw APIError.encoddingError
        }
    }
    
}
