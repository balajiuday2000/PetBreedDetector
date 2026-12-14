//
//  ClassificationResult.swift
//  BreedDetection
//
//  Created by Balaji Udayakumar on 12/14/26.
//

import Foundation

enum Species: String, Sendable {
    case cat = "Cat"
    case dog = "Dog"
}

struct BreedPrediction: Identifiable, Sendable {
    let id: UUID = UUID()
    let breed: String
    let confidence: Double
    
    var detailsURL: URL? {
        var components = URLComponents(string: "https://en.wikipedia.org/wiki/Special:Search")
        components?.queryItems = [URLQueryItem(name: "search", value: breed)]
        return components?.url
    }
}

struct ClassificationResult: Sendable {
    let species: Species
    let predictions: [BreedPrediction]
}
