//
//  FetchListOfMoviesUseCase.swift
//  DemoProject
//
//  Created by Farrukh on 30/12/2026.
//


protocol MovieListServicesProtocol {
    func getMovies() async throws -> ListOfMovies
}

struct FetchListOfMoviesUseCase {
    var service: MovieListServicesProtocol
    
    init(service: MovieListServicesProtocol) {
        self.service = service
        LikeManager.shared.getFromLocal()
    }
    
    func getListOfMovies() async throws -> [MovieModel] {
        let result = try await self.service.getMovies()
        print(result.movies)
        return result.movies
        
    }
    
}

