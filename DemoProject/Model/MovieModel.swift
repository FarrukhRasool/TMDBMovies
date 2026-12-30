//
//  MovieModel.swift
//  DemoProject
//
//  Created by Farrukh on 28/12/2026.
//

import Foundation

enum ImageSizes : String {
    case w185, w500, original
}

enum TBMImages {
    static func getImageUrl(path:String, size: ImageSizes = .w500) -> URL {
        var imageURL = Constants.baseImageURL
        imageURL = imageURL.appending(path: size.rawValue)
        imageURL = imageURL.appending(path: path)
        return imageURL
    }
}


struct MovieModel: Codable, Identifiable, Hashable {
    let id: Int
    let adult: Bool
    let backdropPath: String?
    let genreIds: [Int]
    let originalLanguage: String
    let orignalTitle: String
    let overview: String
    let posterPath: String?
    let popularity: Double
    let releaseDate: String?
    let title: String
    let video: Bool
    let voteAverage: Double?
    let voteCount: Int
    let imageURL: URL?
    
    static let formatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter
    }()
    
    var formattedReleaseDate: Date? {
        guard let releaseDate, !releaseDate.isEmpty else { return nil }
        return Self.formatter.date(from: releaseDate)
    }
    
    var posterFullUrl : URL? {
        guard let posterPath else { return nil }
        return TBMImages.getImageUrl(path: posterPath)
    }
    
    enum CodingKeys: String, CodingKey {
        case id
        case adult
        case backdropPath = "backdrop_path"
        case genreIds = "genre_ids"
        case originalLanguage = "original_language"
        case orignalTitle = "original_title"
        case overview
        case posterPath = "poster_path"
        case popularity
        case releaseDate = "release_date"
        case title
        case video
        case voteAverage = "vote_average"
        case voteCount = "vote_count"
        case imageURL
    }
}
