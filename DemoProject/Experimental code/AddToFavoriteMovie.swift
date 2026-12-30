////
////  AddToFavoriteMovie.swift
////  DemoProject
////
////  Created by Farrukh on 29/12/2026.
////
//
//import Foundation
//
//@Observable
//@MainActor
//class AddToFavoriteMovieUseCase {
//    var service : MovieListingRepositoryImpsProtocol
//    var requestModel : AddToFavoriteMovieRequestModel
//
//    
//    init(service: MovieListingRepositoryImpsProtocol,
//         requestModel : AddToFavoriteMovieRequestModel) {
//        self.service = service
//        self.requestModel = requestModel
//    }
//    
//    func addToFavorite() async throws {
//        let result = try await self.service.addToFaviourateMovies(id: 1, model: requestModel)
//        print(result.message)
//    }
//}
//
//
//
//
//
////{
////  "media_type": "movie",
////  "media_id": 550,
////  "favorite": true
////}
