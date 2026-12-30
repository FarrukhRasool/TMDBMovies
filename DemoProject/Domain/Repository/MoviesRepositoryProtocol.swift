//
//  TMDBRepository.swift
//  DemoProject
//
//  Created by Farrukh on 28/12/2026.
//
import Foundation

protocol FaviourateMoviesRepository {
    func setFavorite(_ movie: MovieModel, isFavorite: Bool, accountID: Int) async throws -> [MovieModel]
    func getFaviourateMovies() throws -> [MovieModel]
}

protocol MovieListingRepository {
    func getMovies() async throws -> ListOfMovies
}

protocol ProfileRepository {
    func getAccountInfo() async throws -> ProfileModel
}
