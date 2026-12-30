//
//  HomeView.swift
//  DemoProject
//
//  Created by Farrukh on 04/10/2026.
//

import SwiftUI

struct HomeView: View {
    @State var viewModel = HomeViewModel()
    
    var body: some View {
        NavigationStack {
            VStack {
                TextField("Search movies...", text: $viewModel.searchText)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal)
                ScrollView {
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing:  16) {
                        ForEach(viewModel.filteredMovies) { movie in
                            NavigationLink(value: movie) {
                                MovieCardView(movie: movie)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                }
            }
            .navigationTitle("Popular Movies")
            .navigationDestination(for: MovieModel.self) { movie in
                DetailsView(viewModel: DetailsViewModel(movie: movie))
            }
            .task {
                do {
                    self.viewModel.movies = try await viewModel.listOfMoviesUseCase.getListOfMovies()
                    try await viewModel.profileUseCase.fetchProfile()
                } catch {
                    print("Error caught: ", error.localizedDescription)
                }
            }
        }
    }
}
//#Preview {
//    ContentView(movies: MoviesList(page: 1, results: [], totalPages: 0))
//}
