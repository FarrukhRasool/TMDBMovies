//
//  TMDBRepository.swift
//  DemoProject
//
//  Created by Farrukh on 28/12/2026.
//


class TMDBMoviesRepository: MovieServicesProtocol {
    let apiService : NetworkServiceProtocol
//    let localDB : LocalDBServiceProtocol
    
    init(apiService: NetworkServiceProtocol
//         , localDB: LocalDBServiceProtocol
    ) {
        self.apiService = apiService
//        self.localDB = localDB
    }
    
    func getMovies() async throws -> ListOfMovies {
        let request = ListOfMoviesAPIRequest()
        let urlRequest = try request.getURLRequest()
        return try await self.apiService.sendRequest(with: urlRequest, responseType: ListOfMovies.self)
    }
    
    func addToFaviourateMovies(id: Int, model: AddToFavoriteMovieRequestModel) async throws -> AddToFavoriteMovieModel {
        var request = AddToFavouriteAPIRequest(id: id)
        request.body = model
        let urlRequest = try request.getURLRequest()
        return try await self.apiService.sendRequest(with: urlRequest, responseType: AddToFavoriteMovieModel.self)
    }
    
    func getAccountInfo() async throws -> ProfileModel {
        var request = GetAccountInfoRequest()
        let urlRequest = try request.getURLRequest()
        return try await self.apiService.sendRequest(with: urlRequest, responseType: ProfileModel.self)
    }
}




//        var queryItems: [URLQueryItem] = [
//            URLQueryItem(name: "vote_average.gte", value: "7.5"),
//            URLQueryItem(name: "vote_count.gte", value: "100"),
//            URLQueryItem(name: "with_original_language", value: "ko"),
//            URLQueryItem(name: "primary_release_year", value: "2026"),
//        ]


//ImageLoader.loadImage(url: order.thumbnailURL) { [weak cell] image in
//      // guard the cell is still showing the same order before applying
//      guard tableView.indexPath(for: cell ?? UITableViewCell()) == indexPath else { return }
//      cell?.thumbnailImageView.image = image
//  }


//private var imageLoadTask: Cancellable?  // or URLSessionDataTask, depending on ImageLoader's API
//
// override func prepareForReuse() {
//     super.prepareForReuse()
//     imageLoadTask?.cancel()
//     imageLoadTask = nil
//     thumbnailImageView.image = nil
//     warningIcon.isHidden = true
// }
//
// func loadThumbnail(url: URL) {
//     imageLoadTask = ImageLoader.loadImage(url: url) { [weak self] image in
//         self?.thumbnailImageView.image = image
//     }
// }

