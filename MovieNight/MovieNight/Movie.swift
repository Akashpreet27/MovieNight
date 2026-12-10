//
//  Movie.swift
//  MovieNight
//
//  Created by Akashpreet Kaur.
//

import Foundation

struct Movie: Codable, Identifiable {
    let id: Int
    let title: String
    let overview: String
    let poster_path: String?
    let release_date: String
}
