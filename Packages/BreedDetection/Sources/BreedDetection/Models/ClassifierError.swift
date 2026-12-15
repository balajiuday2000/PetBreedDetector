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
        case .modelNotLoaded: String(localized:"Something went wrong. Please try again later", bundle: .module)
        case .badImage: String(localized:"The image couldn't be read. Please retry.", bundle: .module)
        case .noPetFound: String(localized:"No pet found in the image. Please retry.", bundle: .module)
        }
    }
}
