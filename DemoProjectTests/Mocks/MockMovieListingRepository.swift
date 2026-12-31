//
//  MockMovieListingRepository.swift
//  DemoProject
//
//  Created by Farrukh on 31/12/2026.
//
@testable import DemoProject
import Testing

final class MockMovieListingRepository: MovieListingRepository {
    var moviesToReturn: [MovieModel] = []
    var errorToThrow: (any Error)?

    func getMovies() async throws -> ListOfMovies {
        if let errorToThrow { throw errorToThrow }
        return ListOfMovies(page: 1, movies: moviesToReturn)
    }
}




