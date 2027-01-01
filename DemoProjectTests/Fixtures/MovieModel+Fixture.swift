//
//  MovieModel+Fixture.swift
//  DemoProject
//
//  Created by Farrukh on 31/12/2026.
//

@testable import DemoProject

extension MovieModel {
    static func fixture(
        id: Int = 1,
        title: String = "Test Movie",
        overview: String = "",
        posterPath: String? = nil,
        voteAverage: Double? = nil
    ) -> MovieModel {
        MovieModel(id: id, adult: false, backdropPath: nil, genreIds: [],
                   originalLanguage: "en", orignalTitle: title, overview: overview,
                   posterPath: posterPath, popularity: 0, releaseDate: nil, title: title,
                   video: false, voteAverage: voteAverage, voteCount: 0, imageURL: nil)
    }
}


