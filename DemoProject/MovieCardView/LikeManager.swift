//
//  LikeManager.swift
//  DemoProject
//
//  Created by Farrukh on 29/12/2026.
//
import Foundation

@Observable
class LikeManager {
    let request : AddToFavoriteMovieServiceProtocol
    let defaults : UserDefaults
    let dataKey = "favoriteMovies"
    var favoriteMovies : [MovieModel] = []
    
    init(request: AddToFavoriteMovieServiceProtocol = AddToFavoriteMovieService(endPoint: Constants.addToFavoritePath, accessToken: Constants.accessToken ),
        defaults : UserDefaults = UserDefaults.standard) {
        self.request = request
        self.defaults = defaults
        self.getFromLocal()
    }
    
   
    func toggleLike(_ model: MovieModel) async throws {
        let isFavorite = favoriteMovies.contains(model)
        try await self.addToFaviorate(movie: model, status: !isFavorite)
        
        if isFavorite {
            favoriteMovies.removeAll { $0 == model }
        } else {
            favoriteMovies.append(model)
        }
        self.saveToLocal()
    }
    
    
    func addToFaviorate(movie: MovieModel, status: Bool) async throws {
        guard let profileId = Profile.shared.id else { return }
        let save = try await request.addToFaviourateMovies(id: profileId, model: AddToFavoriteMovieRequestModel(mediaType: "movie", mediaId: movie.id, favorite: status))
        print(save.message)
        
    }
    
    func saveToLocal(){
        do {
            let data = try JSONEncoder().encode(favoriteMovies)
            self.defaults.set(data, forKey: dataKey)
        } catch {
            print(error)
        }
    }
    
    func getFromLocal() {
        do {
            guard let data = defaults.data(forKey: self.dataKey)
            else { return  }
            self.favoriteMovies = try JSONDecoder().decode([MovieModel].self, from: data)
          
        } catch {
            print(error)
        }
    }
}
