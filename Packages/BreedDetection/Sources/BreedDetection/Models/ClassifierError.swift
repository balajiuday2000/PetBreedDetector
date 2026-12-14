//
//  ClassifierError.swift
//  BreedDetection
//
//  Created by Balaji Udayakumar on 12/14/26.
//

import Foundation

enum ClassifierError: LocalizedError {
    case modelNotLoaded
    case badImage
    case noPetFound
    
    var errorDescription: String? {
        switch self {
        case .modelNotLoaded: "Something went wrong. Please try again later"
        case .badImage: "The image couldn't be read. Please retry."
        case .noPetFound: "No pet found in the image. Please retry."
        }
    }
}
