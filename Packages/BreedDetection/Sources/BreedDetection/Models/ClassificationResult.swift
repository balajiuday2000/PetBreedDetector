//
//  ClassificationResult.swift
//  BreedDetection
//
//  Created by Balaji Udayakumar on 12/14/26.
//

import Foundation

enum Species: Sendable {
    case cat
    case dog
    
    var displayName: String {
        switch self {
        case .cat: String(localized: "Cat", bundle: .module)
        case .dog: String(localized: "Dog", bundle: .module)
        }
    }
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
