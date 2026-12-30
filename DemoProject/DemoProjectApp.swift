//
//  DemoProjectApp.swift
//  DemoProject
//
//  Created by Farrukh on 04/10/2026.
//

import SwiftUI
import Foundation

@main
struct DemoProjectApp: App {
        private let likeManager: LikeManager
        private let homeViewModel: HomeViewModel

        init() {
            let userSession = UserSession()
            let apiConfig = APIConfiguration(baseURL: Constants.baseURL, accessToken: Constants.accessToken)
            let networkService = NetworkService(apiConfig: apiConfig)

            // Data layer: repositories
            let movieRepository = MovieListingRepositoryImp(apiService: networkService)
            let profileRepository = ProfileRepositoryImp(apiService: networkService)
            let favoriteRepository = FavoriteMovieRepositoryImp(apiService: networkService, defaults: .standard)

            // Domain layer: use cases
            let fetchListing = FetchListOfMoviesUseCase(service: movieRepository)
            let fetchProfile = FetchProfileUseCase(service: profileRepository, userSession: userSession)
    
            // Presentation
            homeViewModel = HomeViewModel(listOfMoviesUseCase: fetchListing,
                                                               profileUseCase: fetchProfile)
            likeManager = LikeManager(request: favoriteRepository, defaults: .standard, userSession: userSession)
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
