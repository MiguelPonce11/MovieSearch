//
//  MovieService.swift
//  MovieSearch
//
import Foundation

class MovieService {
    enum Endpoint: Equatable {
        case popularMovies
        case popularTVShows
        case search(query: String)
        
        static func == (lhs: Endpoint, rhs: Endpoint) -> Bool {
            switch (lhs, rhs) {
            case (.popularMovies, .popularMovies), (.popularTVShows, .popularTVShows):
                return true
            case (.search(let a), .search(let b)):
                return a == b
            default:
                return false
            }
        }
        
        var path: String {
            switch self {
            case .popularMovies: return "/movie/popular"
            case .popularTVShows: return "/tv/popular"
            case .search(let query):
                let encoded = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
                return "/search/movie?query=\(encoded)"
            }
        }
    }
    
    func fetchContent(from endpoint: Endpoint) async throws -> [Media] {
        guard let url = URL(string: "\(API.baseURL)\(endpoint.path)") else { throw URLError(.badURL) }
        var request = URLRequest(url: url)
        request.setValue("Bearer \(API.bearerToken)", forHTTPHeaderField: "Authorization")
        let (data, response) = try await URLSession.shared.data(for: request)
        guard let http = response as? HTTPURLResponse, http.statusCode == 200 else { throw URLError(.badServerResponse) }
        return try JSONDecoder().decode(MediaResponse.self, from: data).results
    }

    func fetchCredits(for id: Int, type: Endpoint) async throws -> (director: String, actors: [String]) {
        let mediaType = (type == .popularMovies) ? "movie" : "tv"
        guard let url = URL(string: "\(API.baseURL)/\(mediaType)/\(id)/credits") else { throw URLError(.badURL) }
        
        var request = URLRequest(url: url)
        request.setValue("Bearer \(API.bearerToken)", forHTTPHeaderField: "Authorization")
        
        let (data, _) = try await URLSession.shared.data(for: request)
        let decoded = try JSONDecoder().decode(CreditsResponse.self, from: data)
        
        let director = decoded.crew.first(where: { $0.job == "Director" })?.name ?? "No disponible"
        let actors = Array(decoded.cast.prefix(5).map { $0.name })
        
        return (director, actors)
    }
}
//  Created by Miguel Ponce on 31/03/26.
//

