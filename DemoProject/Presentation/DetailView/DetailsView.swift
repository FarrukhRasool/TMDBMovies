//
//  DetailsView.swift
//  DemoProject
//
//  Created by Farrukh on 29/12/2026.
//

import SwiftUI

struct DetailsView: View {
    @State var viewModel: DetailsViewModel
    @Environment(LikeManager.self) private var likeManager
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                image

                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        title
                        Spacer()
                        likeButton
                    }
                }

                overview
            }
            .padding(20)
        }
        .background(Color.appBackground)
    }

    @ViewBuilder var image: some View {
        if let image = viewModel.movie.posterFullUrl {
            AsyncImage(url: image) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fit)
            } placeholder: {
                ProgressView()
            }
            .frame(maxWidth: .infinity)
            .frame(height: 400)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .shadow(color: .appShadow, radius: 12, x: 0, y: 6)
        } else {
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.appTextSecondary.opacity(0.1))
                    .frame(height: 400)

                ProgressView()
                    .scaleEffect(1.5)
                    .tint(.appAccent)
            }
        }
    }

    var title: some View {
        Text(viewModel.title)
            .font(.system(size: 28, weight: .bold))
            .foregroundColor(.appText)
    }


    @ViewBuilder var overview: some View {
        if let overview = viewModel.overview {
            VStack(alignment: .leading, spacing: 8) {
                Text("Overview")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.appText)

                Text(overview)
                    .font(.body)
                    .foregroundColor(.appTextSecondary)
                    .padding(16)
                    .background(Color.appSecondary.opacity(0.1))
                    .cornerRadius(16)
            }
        }
    }

    var likeButton: some View {
        Button(action: {
            Task {
                do {
                    try await likeManager.toggleLike(viewModel.movie)
                }
                catch {
                    print(error)
                }
            }
        }) {
            Image(systemName: likeManager.favoriteMovies.contains(viewModel.movie) ? "heart.fill" : "heart")
                .font(.system(size: 28))
                .foregroundColor(likeManager.favoriteMovies.contains(viewModel.movie) ? .appAccent : .appTextSecondary)
        }
    }
}

