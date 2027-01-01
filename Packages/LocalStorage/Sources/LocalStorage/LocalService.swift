//
//  LocalService.swift
//  DemoProject
//
//  Created by Farrukh on 31/12/2026.
//
import Foundation

public enum LocalStorageError: Error {
    case dataNotFound
}


public protocol LocalServiceProtocol {
    func load<T: Decodable>(keyName: String, type: T.Type) throws -> T
    func save<T: Encodable>(keyName: String, model: T) throws
}

public struct LocalService: LocalServiceProtocol {
    let defaults: UserDefaults
    
    public init(defaults: UserDefaults = UserDefaults.standard) {
        self.defaults = defaults
    }
    
    public func load<T: Decodable>(keyName: String, type: T.Type) throws -> T {
        guard let data = self.defaults.data(forKey: keyName) else { throw LocalStorageError.dataNotFound }
        return try JSONDecoder().decode(type.self, from: data)
    }
    
    public func save<T>(keyName: String, model: T) throws where T : Encodable {
         let data = try JSONEncoder().encode(model.self)
        self.defaults.set(data, forKey: keyName)
    }
}
