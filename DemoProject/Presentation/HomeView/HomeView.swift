//
//  HomeView.swift
//  DemoProject
//
//  Created by Farrukh on 04/10/2026.
//

import SwiftUI

struct HomeView: View {
    @State private var viewModel: HomeViewModel
    
    init(viewModel: HomeViewModel) {
        self._viewModel = State(initialValue: viewModel)
    }
    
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
                await self.viewModel.load()
            }
        }
    }
}
//#Preview {
//    ContentView(movies: MoviesList(page: 1, results: [], totalPages: 0))
//}
