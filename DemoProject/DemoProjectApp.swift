//
//  DemoProjectApp.swift
//  DemoProject
//
//  Created by Farrukh on 04/10/2026.
//

import SwiftUI
import Foundation
import Networking

@main
struct DemoProjectApp: App {
        private let likeManager: LikeManager
        private let homeViewModel: HomeViewModel

        init() {
            let userSession = UserSession()
            let apiConfig = NetworkConfiguration(baseURL: Constants.baseURL, accessToken: Constants.accessToken)
            let networkService = NetworkService(apiConfig: apiConfig)
            let localService = LocalService(defaults: UserDefaults.standard)

            // Data layer: repositories
            let movieRepository = MovieListingRepositoryImpl(priority: .remoteOnly, apiService: networkService, localService: localService)
            let profileRepository = ProfileRepositoryImpl(apiService: networkService)
            let favoriteRepository = FavoriteMovieRepositoryImpl(apiService: networkService, defaults: .standard)

            // Domain layer: use cases
            let fetchListing = FetchListOfMoviesUseCase(service: movieRepository)
            let fetchProfile = FetchProfileUseCase(service: profileRepository, userSession: userSession)
    
            // Presentation
            homeViewModel = HomeViewModel(listOfMoviesUseCase: fetchListing, profileUseCase: fetchProfile)
            likeManager = LikeManager(request: favoriteRepository, userSession: userSession)
        }

    var body: some Scene {
        WindowGroup {
            TabView{
                HomeView(viewModel: self.homeViewModel)
                    .tabItem {
                        Label("Popular Movies", systemImage: "star.fill")
                    }
                
                SavedView()
                    .tabItem {
                        Label("Likes", systemImage: "heart.fill")
                    }
            }.environment(likeManager)
           
        }
    }
}
