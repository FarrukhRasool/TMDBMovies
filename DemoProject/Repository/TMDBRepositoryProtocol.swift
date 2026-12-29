//
//  TMDBRepository.swift
//  DemoProject
//
//  Created by Farrukh on 28/12/2026.
//

protocol MovieServicesProtocol {
    func getMovies() async throws -> ListOfMovies
    func addToFaviourateMovies(id: Int, model: AddToFavoriteMovieRequestModel) async throws -> AddToFavoriteMovieModel
}



protocol TMDBApiRespository {
    func fetchListOfMoviesFromServer()
}


protocol LocalDBServiceProtocol {
    func fetchListOfMoviesFromDB()
}

