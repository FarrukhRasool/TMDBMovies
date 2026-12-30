//
//  TMDBRepository.swift
//  DemoProject
//
//  Created by Farrukh on 28/12/2026.
//
import Foundation

struct MoviesListService: MovieListServicesProtocol {
    var endPoint: String
    var accessToken: String
    var session: URLSession
    
    init(endPoint: String, accessToken: String, session: URLSession = URLSession.shared) {
        self.endPoint = endPoint
        self.accessToken = accessToken
        self.session = session
    }
    
    
    func getMovies() async throws -> ListOfMovies {
        let url = Constants.baseURL.appending(path: self.endPoint)
        var urlRequest  = URLRequest(url: url)
        urlRequest.httpMethod = HTTPSMethod.get.rawValue
        urlRequest.setValue("Bearer \(self.accessToken)", forHTTPHeaderField: "Authorization")
        urlRequest.setValue("application/json", forHTTPHeaderField: "accept")
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-type")
        
        let (data, response) = try await session.data(for: urlRequest)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.networkError
        }
        
        guard httpResponse.statusCode == 200 else {
            throw APIError.httpError(HTTPSError(rawValue: httpResponse.statusCode) ?? .unknown)
        }
        
        do {
            let result = try JSONDecoder().decode(ListOfMovies.self, from: data)
            return result 
        } catch {
            throw APIError.decodingError
        }
    }
}
