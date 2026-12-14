//
//  BreedScannerViewModel.swift
//  BreedDetection
//
//  Created by Balaji on 12/14/26.
//

import Observation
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
    var image: UIImage?
    private let classifer: BreedClassifier = BreedClassifier()
    
    func analyze(_ image: UIImage) async {
        self.image = image
        state = .analyzing
        do {
            state = .success(try await classifer.classify(image))
        } catch {
            state = .failure(error.localizedDescription)
        }
    }
}


