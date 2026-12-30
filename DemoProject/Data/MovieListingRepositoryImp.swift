//
//  TMDBRepository.swift
//  DemoProject
//
//  Created by Farrukh on 28/12/2026.
//


struct MovieListingRepositoryImp: MovieListingRepository {
    private let apiService : NetworkServiceProtocol
    
    init(apiService: NetworkServiceProtocol) {
        self.apiService = apiService

    }
    
    func getMovies() async throws -> ListOfMovies {
        let request = MovieListingAPIRequest()
        return try await self.apiService.sendRequest(with: request, responseType: ListOfMovies.self)
    }
    
    
}





