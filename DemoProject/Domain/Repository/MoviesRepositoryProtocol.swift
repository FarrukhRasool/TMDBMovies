//
//  TMDBRepository.swift
//  DemoProject
//
//  Created by Farrukh on 28/12/2026.
//

protocol AddToFaviourateMoviesRepository {
    func addToFaviourateMovies(id: Int, model: AddToFavoriteMovieRequestModel) async throws -> AddToFavoriteMovieModel
}

protocol MovieListingRepository {
    func getMovies() async throws -> ListOfMovies
}

protocol ProfileRepository {
    func getAccountInfo() async throws -> ProfileModel
}
