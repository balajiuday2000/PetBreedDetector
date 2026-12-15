//
//  BreedScannerViewModel.swift
//  BreedDetection
//
//  Created by Balaji on 12/14/26.
//

import Observation
import PetCore
import UIKit

@MainActor
@Observable
final class BreedScannerViewModel {
    enum State {
        case idle
        case analyzing
        case success(ClassificationResult)
        case failure(String)
    }
    
    var state: State = .idle
    var savedPredictionID: UUID?
    var image: UIImage?
    private let classifer: BreedClassifier = BreedClassifier()
    
    func analyze(_ image: UIImage) async {
        self.image = image
        state = .analyzing
        savedPredictionID = nil
        do {
            state = .success(try await classifer.classify(image))
        } catch {
            state = .failure(error.localizedDescription)
        }
    }

    func identifiedPet(for prediction: BreedPrediction) async -> IdentifiedPet? {
        guard let image, let photo = await Self.jpegData(from: image) else { return nil }
        return IdentifiedPet(
            breed: prediction.breed,
            confidence: prediction.confidence,
            photo: photo
        )
    }

    @concurrent
    private static func jpegData(from image: UIImage) async -> Data? {
        image.jpegData(compressionQuality: 0.8)
    }
}


