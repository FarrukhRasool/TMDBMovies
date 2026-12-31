//
//  TMDBRepository.swift
//  DemoProject
//
//  Created by Farrukh on 28/12/2026.
//

enum DecisionPolicy {
    case remoteOnly
    case localOnly
    case remoteFirst
    case localFirst
}

struct MovieListingRepositoryImpl: MovieListingRepository {
    private let apiService : NetworkServiceProtocol
    private let localService: LocalServiceProtocol
    let priority: DecisionPolicy
    
    init(priority: DecisionPolicy,
        apiService: NetworkServiceProtocol,
        localService: LocalServiceProtocol) {
        self.priority = priority
        self.apiService = apiService
        self.localService = localService
    }
    
    func getMovies() async throws -> ListOfMovies {
        switch priority {
        case .remoteOnly:
            return try await self.getMoviesFromServer()
        case .localOnly:
            return try self.loadMoviesFromLocal()
        case .remoteFirst:
            do {
                let results = try await self.getMoviesFromServer()
                try self.saveToLocal(model: results)
                return results
            } catch {
                guard let cache = try? self.loadMoviesFromLocal() else { throw APIError.networkError }
                return cache
            }
        case .localFirst:
            if let cache = try? self.loadMoviesFromLocal()  {
                return cache
            }
            let result = try await self.getMoviesFromServer()
            try self.saveToLocal(model: result)
            return result
        }
    
    }
    
    func getMoviesFromServer() async throws-> ListOfMovies {
        let request = MovieListingAPIRequest()
        let result = try await self.apiService.sendRequest(with: request, responseType: ListOfMovies.self)
        return result
    }
    
    func loadMoviesFromLocal() throws -> ListOfMovies {
        let request = MoviesLocalRequest()
        return try self.localService.load(keyName: request.keyName, type: ListOfMovies.self)
    }
    
    func saveToLocal(model: ListOfMovies) throws {
        let request = MoviesLocalRequest()
        try self.localService.save(keyName: request.keyName, type: model)
    }
    
}





