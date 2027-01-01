//
//  TMDBRepository.swift
//  DemoProject
//
//  Created by Farrukh on 28/12/2026.
//
import Foundation


protocol MovieListingRepository {
    func getMovies() async throws -> ListOfMovies
}

protocol ProfileRepository {
    func getAccountInfo() async throws -> ProfileModel
} 
