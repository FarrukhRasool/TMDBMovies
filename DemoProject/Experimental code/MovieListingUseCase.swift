////
////  MovieListingUseCase.swift
////  DemoProject
////
////  Created by Farrukh on 29/12/2026.
////
//
//import Foundation
//import Combine
//
//@Observable
//@MainActor
//class MovieListingUseCase {
//    private(set) var movies: [MovieModel] = []
//    private(set) var isLoading: Bool = false
//    private(set) var error: String?
//    var filters: [String:String?] = ["primary_release_year": "2026"]
//    
//    let service: MovieListingRepositoryImpsProtocol
//    private var page = 1
//    private var totalPages: Int = Int.max
//    private var loadMovies : Task<Void, Never>?
//    
//    init(service: MovieListingRepositoryImpsProtocol) {
//        self.service = service
//    }
//    
//    func filterChanges(_ newFilters: [String: String?]) async throws -> Void {
//        loadMovies?.cancel()
//        movies.removeAll()
//        self.filters = newFilters
//        page = 1
//        totalPages = Int.max
//        loadMovies = Task { await load() }
//    }
//    
//    func loadNextPage()  -> Void {
//        guard !isLoading else { return }
//        loadMovies = Task { await load() }
//    }
//    
//    func load() async -> Void {
//        defer {
//            if !Task.isCancelled {
//                self.isLoading = false
//            }
//        }
//        do {
//            let result = try await self.service.getMovies()
//            try Task.checkCancellation()
//            movies.append(contentsOf: result.movies)
//            page += 1
//        } catch {
//            guard !Task.isCancelled else { return }
//            self.error = error.localizedDescription
//        }
//    }
//}
