//
//  SavedView.swift
//  DemoProject
//
//  Created by Farrukh on 29/12/2026.
//

import SwiftUI

struct SavedView: View {
    @Environment(LikeManager.self) var likeManager
    
    var body: some View {
        NavigationStack{
            ScrollView {
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                    ForEach(self.likeManager.favoriteMovies, id: \.id) { movie in
                        NavigationLink {
                            DetailsView(viewModel: DetailsViewModel(movie: movie))
                        } label: {
                            MovieCardView(movie: movie)
                        }
                    }
                }
            }
            .navigationTitle("Saved Movies")
        }
    }
}

//#Preview {
//    SavedView()
//}
