//
//  FavortiteMovieModel.swift
//  FavoriteFeature
//
//  Created by Farrukh on 01/01/2027.
//


public struct FavoriteMovieModel: Codable, Sendable , Equatable {
    public let id: Int
    public let title: String
    public let overview : String
    public let posterPath : String?
    public let voteAverage : Double?
    
    public init(id: Int ,title: String, overview: String, posterPath: String?, voteAverage: Double?) {
        self.id = id
        self.title = title
        self.overview = overview
        self.posterPath = posterPath
        self.voteAverage = voteAverage
    }
}
