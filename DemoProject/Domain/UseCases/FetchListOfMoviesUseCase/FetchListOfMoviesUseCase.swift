//
//  FetchListOfMoviesUseCase.swift
//  DemoProject
//
//  Created by Farrukh on 30/12/2026.
//

import Foundation

struct FetchListOfMoviesUseCase {
    let service : MovieListingRepository
    
    init(service: MovieListingRepository)  {
        self.service = service
    }
    
    func getListOfMovies() async throws -> [MovieModel] {
        let result  = try await self.service.getMovies()
        return result.movies
    }
}
