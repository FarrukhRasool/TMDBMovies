//
//  DetailViewModel.swift
//  DemoProject
//
//  Created by Farrukh on 29/12/2026.
//
import SwiftUI
import Foundation

@Observable
final class DetailsViewModel {

    let movie: MovieModel

    init(movie: MovieModel) {
        self.movie = movie
    }

    var movieId: Int {
        movie.id
    }

    var title: String {
        movie.title
    }

    var overview: String? {
        movie.overview
    }

    var voteAverage: Double {
        movie.voteAverage ?? 0
    }
}
