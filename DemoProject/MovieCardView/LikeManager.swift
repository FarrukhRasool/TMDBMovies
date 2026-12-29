//
//  LikeManager.swift
//  DemoProject
//
//  Created by Farrukh on 29/12/2026.
//
import Foundation

@Observable
class LikeManager {
    let request = TMDBMoviesRepository(apiService: NetworkService())
    let localFavoriteMovies = UserDefaults.standard
    let dataKey = "favoriteMovies"
    var favoriteMovies : [MovieModel] = []
    
    static let shared = LikeManager()
    private init(){}
   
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
            self.localFavoriteMovies.set(data, forKey: dataKey)
        } catch {
            print(error)
        }
    }
    
    func getFromLocal() {
        do {
            guard let data = localFavoriteMovies.data(forKey: self.dataKey)
            else { return  }
            self.favoriteMovies = try JSONDecoder().decode([MovieModel].self, from: data)
          
        } catch {
            print(error)
        }
    }
}
