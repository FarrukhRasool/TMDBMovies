//
//  FavoriteMoviesRepository.swift
//  FavoriteFeature
//
//  Created by Farrukh on 01/01/2027.
//

enum LocalStorageKey: String {
    case movies = "tmdb-movies"
    case favorites = "favoriteMovies"
}

public protocol FavoriteMoviesRepository {
    func setFavorite(_ movie: FavoriteMovieModel, isFavorite: Bool, accountID: Int) async throws -> [FavoriteMovieModel]
}
