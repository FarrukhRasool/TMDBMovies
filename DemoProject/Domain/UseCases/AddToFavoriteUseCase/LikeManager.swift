//
//  LikeManager.swift
//  DemoProject
//
//  Created by Farrukh on 29/12/2026.
//
import Foundation



@Observable
class LikeManager {
    let request : AddToFaviourateMoviesRepository
    let defaults : UserDefaults
    let dataKey = "favoriteMovies"
    var favoriteMovies : [MovieModel] = []
    var userSession: UserSession
    
    init(request: AddToFaviourateMoviesRepository, defaults: UserDefaults, userSession: UserSession){
        self.request = request
        self.defaults = defaults
        self.userSession = userSession
        self.getFromUserDefault()
    }
   
    func toggleLike(_ model: MovieModel) async throws {
        let isFavorite = favoriteMovies.contains(model)
        try await self.addToFaviorate(movie: model, status: !isFavorite)
        
        if isFavorite {
            favoriteMovies.removeAll { $0 == model }
        } else {
            favoriteMovies.append(model)
        }
        self.saveToUserDefault()
    }
    
    
    func addToFaviorate(movie: MovieModel, status: Bool) async throws {
        guard let id = self.userSession.id else { return }
        let save = try await request.addToFaviourateMovies(id: id,
                                                           model: AddToFavoriteMovieRequestModel(mediaType: "movie", mediaId: movie.id, favorite: status))
        print(save.message)
        
    }
    
    func saveToUserDefault() {
        do {
            let data = try JSONEncoder().encode(favoriteMovies)
            self.defaults.set(data, forKey: dataKey)
        } catch {
            print(error)
        }
    }
    
    func getFromUserDefault() {
        do {
            guard let data = defaults.data(forKey: self.dataKey)
            else { return  }
            self.favoriteMovies = try JSONDecoder().decode([MovieModel].self, from: data)
          
        } catch {
            print(error)
        }
    }
}
