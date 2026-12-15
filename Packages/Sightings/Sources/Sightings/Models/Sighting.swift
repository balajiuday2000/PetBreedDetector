//
//  Sighting.swift
//  Sightings
//
//  Created by Balaji Udayakumar on 12/15/26.
//

import CoreLocation
import Foundation
import PetCore
import SwiftData


@Model
final class Sighting {
    var breed: String
    var confidence: Double
    var date: Date
    var latitude: Double?
    var longitude: Double?
    @Attribute(.externalStorage) var photo: Data

    init(pet: IdentifiedPet, date: Date = .now, location: CLLocationCoordinate2D? = nil) {
        self.breed = pet.breed
        self.confidence = pet.confidence
        self.date = date
        self.latitude = location?.latitude
        self.longitude = location?.longitude
        self.photo = pet.photo
    }

    var coordinate: CLLocationCoordinate2D? {
        guard let latitude, let longitude else { return nil }
        return CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}
