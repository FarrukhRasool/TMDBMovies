//
//  ContentViewModel.swift
//  DemoProject
//
//  Created by Farrukh on 29/12/2026.
//
import SwiftUI
import Foundation

@Observable
class HomeViewModel {
    let request = TMDBMoviesRepository(apiService: NetworkService())
    var movies : [MovieModel] = []
    var searchText = ""
    
    init() {
        LikeManager.shared.getFromLocal()
    }
    
    func getProfileInfo() async throws {
        let profile = try await request.getAccountInfo()
        Profile.shared.id = profile.id
        Profile.shared.name = profile.username
        print(profile.username)
    }
    
    func getListOfMovies() async throws {
        let result = try await request.getMovies()
        self.movies = result.movies
        print(movies)
    }
    
    var filteredMovies: [MovieModel] {
            guard !searchText.isEmpty else {
                return movies
            }

            return movies.filter {
                $0.title.localizedCaseInsensitiveContains(searchText)
            }
    }
}
