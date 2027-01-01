//
//  LocalService.swift
//  DemoProject
//
//  Created by Farrukh on 31/12/2026.
//
import Foundation
import Networking

protocol LocalServiceProtocol {
    func load<T: Decodable>(keyName: String, type: T.Type) throws -> T
    func save<T: Encodable>(keyName: String, type: T) throws
}

struct LocalService: LocalServiceProtocol {
    let defaults: UserDefaults
    func load<T: Decodable>(keyName: String, type: T.Type) throws -> T {
        guard let data = self.defaults.data(forKey: keyName) else { throw APIError.decodingError }
        return try JSONDecoder().decode(type.self, from: data)
    }
    
    func save<T>(keyName: String, type: T) throws where T : Encodable {
         let data = try JSONEncoder().encode(type.self)
        self.defaults.set(data, forKey: keyName)
    }
}
