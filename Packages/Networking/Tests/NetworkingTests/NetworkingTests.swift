import Foundation
import Testing
@testable import Networking

struct FakeEncodable: Encodable {
    let name = "movie"
    let id = 1
}

struct FakeRequestable: JSONRequestable {
    var endPoint: String { "fake" }
    var method: HTTPMethod { .post }
    var body: Encodable? { FakeEncodable() }
    var queryParams: [String: String]? { ["page": "1"] }
}

struct NetworkingTests {
    func makeFakeConfiguration() -> NetworkConfiguration {
        return NetworkConfiguration(
            baseURL: URL(string: "https://www.example.com")!,
            accessToken: "fake-token"
        )
    }

    @Test func urlHasCorrectQuery() {
        let configuration = makeFakeConfiguration()
        let request = FakeRequestable()

        let url = request.getURL(baseURL: configuration.baseURL)

        #expect(url.absoluteString == "https://www.example.com/fake?page=1")
    }
}
