//
//  MoviesLocalRequest.swift
//  DemoProject
//
//  Created by Farrukh on 31/12/2026.
//
import Foundation

protocol LocalRequestProtocol {
    var defaults : UserDefaults { get }
    var keyName : String { get }
}

struct MoviesLocalRequest: LocalRequestProtocol {
    var defaults: UserDefaults {
        UserDefaults.standard
    }
    
    var keyName: String {
        "tmdb-movies"
    }
}
