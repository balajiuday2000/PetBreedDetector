//
//  BreedClassifier.swift
//  BreedDetection
//
//  Created by Balaji Udayakumar on 12/14/26.
//

import CoreML
import Foundation
import UIKit
import Vision

actor BreedClassifier {
    static let modelName = "MobileNetV2"
    private var cachedModel: VNCoreMLModel?
    
    func classify(_ image: UIImage) throws -> ClassificationResult {
        guard let cgImage = image.cgImage else { throw ClassifierError.badImage }
        
        let handler = VNImageRequestHandler(
            cgImage: cgImage,
            orientation: CGImagePropertyOrientation(image.imageOrientation)
        )
        
        // Identify species using Vision's built in request
        let animalRequest = VNRecognizeAnimalsRequest()
        try handler.perform([animalRequest])
        let largest = animalRequest.results?.max {
            $0.boundingBox.width * $0.boundingBox.height < $1.boundingBox.width * $1.boundingBox.height
        }
        guard let animal = largest, let label = animal.labels.first else {
            throw ClassifierError.noPetFound
        }
        let species: Species = label.identifier == VNAnimalIdentifier.cat.rawValue ? .cat : .dog
        
        // Identify the breed using the model
        let request = VNCoreMLRequest(model: try loadModel())
        request.imageCropAndScaleOption = .scaleFit
        request.regionOfInterest = animal.boundingBox
            .insetBy(dx: -0.05, dy: -0.05)
            .intersection(CGRect(x: 0, y: 0, width: 1, height: 1))
        try handler.perform([request])

        // Return the result
        let observations = request.results as? [VNClassificationObservation] ?? []
        let predictions = observations.prefix(3).map {
            BreedPrediction(
                breed: Self.displayName(for: $0.identifier),
                confidence: Double($0.confidence)
            )
        }
        return ClassificationResult(species: species, predictions: predictions)
    }

    private func loadModel() throws -> VNCoreMLModel {
        if let cachedModel { return cachedModel }

        guard let url = Bundle.module.url(forResource: Self.modelName, withExtension: "mlmodelc") else {
            throw ClassifierError.modelNotLoaded
        }

        let configuration = MLModelConfiguration()
        #if targetEnvironment(simulator)
        configuration.computeUnits = .cpuOnly
        #endif

        let model = try VNCoreMLModel(for: MLModel(contentsOf: url, configuration: configuration))
        cachedModel = model
        return model
    }
    
    static func displayName(for identifier: String) -> String {
        let first = identifier.split(separator: ",").first.map(String.init) ?? identifier
        return first.trimmingCharacters(in: .whitespaces).capitalized
    }
}

private extension CGImagePropertyOrientation {
    init(_ orientation: UIImage.Orientation) {
        switch orientation {
        case .up: self = .up
        case .down: self = .down
        case .left: self = .left
        case .right: self = .right
        case .upMirrored: self = .upMirrored
        case .downMirrored: self = .downMirrored
        case .leftMirrored: self = .leftMirrored
        case .rightMirrored: self = .rightMirrored
        @unknown default: self = .up
        }
    }
}
