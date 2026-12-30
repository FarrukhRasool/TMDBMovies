////
////  ViewModel2.swift
////  DemoProject
////
////  Created by Farrukh on 01/11/2026.
////
//
//// domain layer
//import Foundation
//import Combine
//
//protocol FeedService {
//    func fetchPage(page: Int,_ completion: @escaping (Result<Page, Error>) -> Void)
//    func fetchPage(page: Int) async throws -> Page
//}
//
//struct Page: Codable {
//    let hasMore: Bool
//    let data: [String]
//}
//
//struct Model {
//    var hasMore: Bool
//    var data: [String]
//    
//    init(hasMore: Bool = false, data: [String] = []) {
//        self.hasMore = hasMore
//        self.data = data
//    }
//}
//
//@Observable
//class FetchFeedUseCase {
//    var model = Model()
//    var hasMore: Bool = true
//    var page: Int = 0
//    var isLoading: Bool = false
//    var error: ApiError = .unknown
//    let feedService: FeedService
//    var handler : Task<Void, Never>?
//    
//    init(service: FeedService){
//        self.feedService = service
//    }
//    
//    func loadNextPage() {
//        if hasMore {
//            page += 1
//            self.fetchRequest()
//        }
//    }
//    
//    func loadNextPage2() {
//        self.handler?.cancel()
//        if hasMore {
//            page += 1
//            self.fetchRequest()
//            guard !self.isLoading else { return }
//            self.handler = Task { await self.fetchRequest2() }
//        }
//    }
//    
//    func fetchRequest() {
//        self.isLoading = true
//        self.feedService.fetchPage(page: self.page) { response in
//            switch response {
//            case .success(let model):
//                self.model.data.append(contentsOf: model.data)
//                self.isLoading = false
//            case .failure(let error):
//                self.error = error as! ApiError
//                self.isLoading = false
//            }
//        }
//    }
//    
//    func fetchRequest2() async  {
//        defer {
//            if !Task.isCancelled {
//                self.isLoading = false
//            }
//        }
//        do {
//            self.isLoading = true
//            let model = try await self.feedService.fetchPage(page: self.page)
//            try Task.checkCancellation()
//            self.model.data.append(contentsOf: model.data)
//           
//        } catch {
//            self.error = error  as! ApiError
//        }
//        
//    }
//}
//
//
//
//
//@Observable
//class FeedViewModel {
//    let useCase: FetchFeedUseCase
//    init(service: FeedService) {
//        self.useCase = FetchFeedUseCase(service: service)
//    }
//}
//
//
//
//
//extension FeedService {
//    func fetchPage(page: Int) async throws -> Page {
//        fatalError("fetchPage(page:) has not been implemented")
//    }
//    
//    func fetchPage(page: Int,_ completion: @escaping (Result<Page, Error>) -> Void) {
//        fatalError("fetchPage(page:completion:) has not been implemented")
//    }
//}
//
//
//// data layer
//
//struct FeedServiceImpl: FeedService {
//    let accessToken: String
//    let endPoint: String
//    let session: URLSession
//    
//    init(accessToken: String,
//         endPoint: String,
//         session: URLSession = URLSession.shared) {
//        self.accessToken = accessToken
//        self.endPoint = endPoint
//        self.session = session
//    }
//    
//    func fetchPage(page: Int) async throws -> Page {
//        guard var urlComponents = URLComponents(string: self.endPoint),
//              let url = urlComponents.url else { throw ApiError.invalideURL}
//        
//        urlComponents.queryItems = [URLQueryItem(name: "page", value: page.description)]
//        var urlRequest = URLRequest(url: url)
//        
//        urlRequest.httpMethod = "GET"
//        urlRequest.setValue("Bearer toker: \(self.accessToken)", forHTTPHeaderField: "Authorization")
//        urlRequest.setValue("application/json", forHTTPHeaderField: "Accept")
//        
//        let data: Data
//        let response: URLResponse
//        
//        do {
//            (data, response) = try await self.session.data(for: urlRequest)
//        } catch {
//            throw ApiError.unknown
//        }
//        
//        guard  let res = response as? HTTPURLResponse, res.statusCode == 200
//        else {
//            throw ApiError.unknown
//        }
//        
//        do {
//            let decoder = JSONDecoder()
//            decoder.keyDecodingStrategy = .convertFromSnakeCase
//            let model = try decoder.decode(Page.self, from: data)
//            return model
//        } catch {
//            throw ApiError.decodingError
//        }
//    }
//    
//    
//    func fetchPage(page: Int, _ completion: @escaping(Result<Page, any Error>) -> Void) {
//        guard var urlComponents = URLComponents(string: self.endPoint),
//        let url = urlComponents.url else { return }
//        
//        urlComponents.queryItems = [URLQueryItem(name: "page", value: page.description)]
//        var urlRequest = URLRequest(url: urlComponents.url!)
//        
//        urlRequest.httpMethod = "GET"
//        urlRequest.setValue("Bearer toker: \(self.accessToken)", forHTTPHeaderField: "Authorization")
//        urlRequest.setValue("application/json", forHTTPHeaderField: "Accept")
//        
//        self.session.dataTask(with: urlRequest) { data, response, _  in
//            guard let httpResponse = response as? HTTPURLResponse,
//                  let data else { return }
//            guard httpResponse.statusCode == 200 else {
//                completion(.failure(ApiError.unknown))
//                return
//            }
//           
//            do {
//                let decoder = JSONDecoder()
//                decoder.keyDecodingStrategy = .convertFromSnakeCase
//                let pageModel = try decoder.decode(Page.self, from: data)
//                completion(.success(pageModel))
//            } catch {
//                completion(.failure(ApiError.decodingError))
//            }
//        }.resume()
//    }
//    
//}
//
//enum ApiError : LocalizedError {
//    case unknown
//    case decodingError
//    case invalideURL
//}
