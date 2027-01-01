//
//  DiscoverMoviesModel.swift
//  DemoProject
//
//  Created by Farrukh on 28/12/2026.
//

nonisolated struct ListOfMovies: Codable {
    let page: Int
    let movies: [MovieModel]
    
    init(page: Int, movies: [MovieModel]) {
        self.page = page
        self.movies = movies
    }
    
    enum CodingKeys: String, CodingKey {
        case movies = "results"
        case page
    }
    
}
