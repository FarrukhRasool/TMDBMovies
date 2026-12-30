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
    var listOfMoviesUseCase : FetchListOfMoviesUseCase
    let profileUseCase : FetchProfileUseCase
    var searchText = ""
    private(set) var movies: [MovieModel] = []
    private(set) var errorMessage: String?

    init(
        listOfMoviesUseCase: FetchListOfMoviesUseCase = FetchListOfMoviesUseCase(
            service: MoviesListService(endPoint: Constants.dicoverMoviesPath, accessToken: Constants.accessToken)),
        profileUseCase: FetchProfileUseCase = FetchProfileUseCase(
            service: ProfileService(endPoint: Constants.getAccountInfoPath, accessToken: Constants.accessToken))
    ) {
        self.listOfMoviesUseCase = listOfMoviesUseCase
        self.profileUseCase = profileUseCase
    }
    
    var filteredMovies: [MovieModel] {
        guard !searchText.isEmpty else {
                return self.movies
        }

        return self.movies.filter {
            $0.title.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    func load() async {
        do {
            movies = try await self.listOfMoviesUseCase.getListOfMovies()
            try await self.profileUseCase.fetchProfile()
        } catch let error {
            errorMessage = error.localizedDescription
        }
    }
}
