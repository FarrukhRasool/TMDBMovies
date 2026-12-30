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
    var movies : [MovieModel] = []
    
    init() {
        listOfMoviesUseCase = FetchListOfMoviesUseCase(service:
                                                        MoviesListService(endPoint: Constants.dicoverMoviesPath, accessToken: Constants.accessToken))
        
        profileUseCase = FetchProfileUseCase(service:
                                                ProfileService(endPoint: Constants.getAccountInfoPath,
                                                               accessToken: Constants.accessToken))
    }
    
    var filteredMovies: [MovieModel] {
            guard !searchText.isEmpty else {
                return self.movies
            }

            return self.movies.filter {
                $0.title.localizedCaseInsensitiveContains(searchText)
            }
    }
}
