//
//  MovieService.swift
//  MovieNight
//
//  Created by Akashpreet Kaur.
//

import Foundation

class MovieService {

    let baseURL = "http://localhost:3000"

    func getMovies() async throws -> [Movie] {
        let url = URL(string: "\(baseURL)/movies")!
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode([Movie].self, from: data)
    }

    func searchMovies(name: String) async throws -> [Movie] {
        let url = URL(string: "\(baseURL)/search?name=\(name.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")")!
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode([Movie].self, from: data)
    }

    func getMoviesByGenre(id: Int) async throws -> [Movie] {
        let url = URL(string: "\(baseURL)/genre?id=\(id)")!
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode([Movie].self, from: data)
    }

    func getWatchlist() async throws -> [Movie] {
        let url = URL(string: "\(baseURL)/watchlist")!
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode([Movie].self, from: data)
    }
    
    func saveMovie(_ movie: Movie) async throws {
        let url = URL(string: "\(baseURL)/watchlist")!

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let data = try JSONEncoder().encode(movie)
        request.httpBody = data

        let (_, _) = try await URLSession.shared.data(for: request)
    }
    
    func removeMovie(id: Int) async throws {
        let url = URL(string: "\(baseURL)/watchlist/\(id)")!

        var request = URLRequest(url: url)
        request.httpMethod = "DELETE"

        let (_, _) = try await URLSession.shared.data(for: request)
    }

}
