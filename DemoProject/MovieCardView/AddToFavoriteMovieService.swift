//
//  MovieServicesProtocol.swift
//  DemoProject
//
//  Created by Farrukh on 28/12/2026.
//
import Foundation

protocol AddToFavoriteMovieServiceProtocol {
    func addToFaviourateMovies(id: Int, model: AddToFavoriteMovieRequestModel) async throws -> AddToFavoriteMovieModel
}

struct AddToFavoriteMovieService :  AddToFavoriteMovieServiceProtocol {
    var endPoint: String
    var accessToken: String
    var session: URLSession
    
    init(endPoint: String,
         accessToken: String,
         session: URLSession = URLSession.shared
    ) {
        self.endPoint = endPoint
        self.accessToken = accessToken
        self.session = session
    }
    
    func addToFaviourateMovies(id: Int, model: AddToFavoriteMovieRequestModel) async throws -> AddToFavoriteMovieModel {
        let endPoint = String(format: Constants.addToFavoritePath, id)
        let url = Constants.baseURL.appending(path: endPoint)
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = HTTPSMethod.post.rawValue
        
        urlRequest.setValue("Bearer \(self.accessToken)", forHTTPHeaderField: "Authorization")
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-type")
        urlRequest.setValue("applicaiton/json", forHTTPHeaderField: "accept")
        
        do {
            urlRequest.httpBody = try JSONEncoder().encode(model)
        } catch {
            throw APIError.encodingError
        }
        
        let (data, response) = try await session.data(for: urlRequest)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.networkError
        }
        
        guard [200, 201].contains(httpResponse.statusCode) else {
            throw APIError.httpError(HTTPSError(rawValue: httpResponse.statusCode) ?? .unknown)
        }
        
        do {
            let result = try JSONDecoder().decode(AddToFavoriteMovieModel.self, from: data)
            return result
        } catch {
            throw APIError.decodingError
        }
    }
}
