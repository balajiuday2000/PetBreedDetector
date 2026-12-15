//
//  PetCore.swift
//  PetCore
//
//  Created by Balaji Udayakumar on 12/15/26.
//

import Foundation

public struct IdentifiedPet: Sendable {
    public let breed: String
    public let confidence: Double
    public let photo: Data

    public init(breed: String, confidence: Double, photo: Data) {
        self.breed = breed
        self.confidence = confidence
        self.photo = photo
    }
}
