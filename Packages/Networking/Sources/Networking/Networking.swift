// The Swift Programming Language
// https://docs.swift.org/swift-book
import Foundation

public struct NetworkConfiguration {
    let baseURL: URL
    let accessToken: String
    public init(baseURL: URL, accessToken: String) {
        self.baseURL = baseURL
        self.accessToken = accessToken
    }
}
