//
//  Media.swift
//  MovieSearch
//
import Foundation

struct Media: Decodable, Identifiable {
    let id: Int
    let title: String?
    let name: String?
    let overview: String
    let posterPath: String?
    let voteAverage: Double

    var displayName: String {
        return title ?? name ?? "Sin título"
    }

    enum CodingKeys: String, CodingKey {
        case id, title, name, overview
        case posterPath = "poster_path"
        case voteAverage = "vote_average"
    }

    var posterURL: URL? {
        guard let path = posterPath else { return nil }
        return URL(string: API.imageBase + path)
    }
}

struct MediaResponse: Decodable {
    let results: [Media]
}

struct CreditsResponse: Decodable {
    let cast: [CastMember]
    let crew: [CrewMember]
}

struct CastMember: Decodable, Identifiable {
    let id: Int
    let name: String
}

struct CrewMember: Decodable {
    let job: String
    let name: String
}
//  Created by Miguel Ponce on 31/03/26.
//

