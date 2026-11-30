//
//  MostPopularMovies.swift
//  MovieQuiz
//
//  Created by Raisa Wr on 24.11.2026.
//


import Foundation

struct MostPopularMovies: Codable {
    let success: Bool
    let errorMessage: String?
    let items: [MostPopularMovie]
}

struct MostPopularMovie: Codable {
    let title: String
    let rating: Double
    let imageURL: URL

    private enum CodingKeys: String, CodingKey {
        case title = "fullTitle"
        case rating = "imDbRating"
        case imageURL = "image"
    }
}
