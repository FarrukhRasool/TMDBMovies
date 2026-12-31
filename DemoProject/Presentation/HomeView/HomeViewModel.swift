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
    let listOfMoviesUseCase: FetchListOfMoviesUseCase
    let profileUseCase: FetchProfileUseCase
    var movies : [MovieModel]
    var searchText : String
    var errorMessage: String = ""
    
    init(listOfMoviesUseCase: FetchListOfMoviesUseCase,
         profileUseCase: FetchProfileUseCase,
         movies: [MovieModel] = [], searchText: String = "") {
        self.listOfMoviesUseCase = listOfMoviesUseCase
        self.profileUseCase = profileUseCase
        self.movies = movies
        self.searchText = searchText
    }
    
    func load() async {
        do {
            self.movies = try await self.listOfMoviesUseCase.getListOfMovies()
        } catch let e {
            errorMessage = e.localizedDescription
        }
       
        try? await self.profileUseCase.getProfileInfo()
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
