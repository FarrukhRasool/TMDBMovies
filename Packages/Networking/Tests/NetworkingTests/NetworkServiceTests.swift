//
//  HTTPSession.swift
//  Networking
//
//  Created by Farrukh on 01/01/2027.
//
import Testing
@testable import Networking

struct FakeMovie: Decodable, Sendable {
    let id: Int
    let title: String
}

struct FackSession: HTTPSession {
    let responseText: String
    let statusCode: Int
    
    func data(for request: URLRequest) async throws -> (Data, URLResponse) {
        let response = HTTPURLResponse(url: request.url!, statusCode: 200, httpVersion: nil, headerFields: nil)
        let data = Data(responseText.utf8)
        return (data, response)
    }
}

struct NetworkServiceTests {
    func makeService(responseText: String, statusCode: Int) -> NetworkService {
            let configuration = NetworkConfiguration(
                baseURL: URL(string: "https://www.example.com")!,
                accessToken: "fake-token"
            )
            let session = FakeSession(responseText: responseText, statusCode: statusCode)
            return NetworkService(configuration: configuration, session: session)
    }
    
    @Test func returnsMovieWhenRequestSucceeds() async throws {
            let service = makeService(
                responseText: #"{"id": 550, "title": "Fight Club"}"#,
                statusCode: 200
            )

            let movie = try await service.sendRequest(
                with: FakeRequestable(),
                responseType: FakeMovie.self
            )

            #expect(movie.id == 550)
            #expect(movie.title == "Fight Club")
        }
    
    @Test func returnsMovieWhenRequestSucceeds() async throws {
            let service = makeService(
                responseText: #"{"id": 550, "title": "Fight Club"}"#,
                statusCode: 200
            )

            let movie = try await service.sendRequest(
                with: FakeRequestable(),
                responseType: FakeMovie.self
            )

            #expect(movie.id == 550)
            #expect(movie.title == "Fight Club")
        }
}
