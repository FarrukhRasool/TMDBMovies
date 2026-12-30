//
//  AddToFavoriteMovieRepositoryImp.swift
//  DemoProject
//
//  Created by Farrukh on 30/12/2026.
//

import Foundation

struct AddToFavoriteMovieRepositoryImp: AddToFaviourateMoviesRepository {
    private let apiService : NetworkServiceProtocol
    
    init(apiService: NetworkServiceProtocol) {
        self.apiService = apiService
    }
    
    func addToFaviourateMovies(id: Int, model: AddToFavoriteMovieRequestModel) async throws -> AddToFavoriteMovieModel {
        var request = AddToFavouriteAPIRequest(id: id)
        request.body = model
        return try await self.apiService.sendRequest(with: request, responseType: AddToFavoriteMovieModel.self)
    }
    
}
