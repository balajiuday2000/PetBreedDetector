//
//  MockSightingStore.swift
//  Sightings
//
//  Created by Balaji Udayakumar on 12/16/26.
//

#if DEBUG
import CoreLocation
import PetCore
import UIKit

extension SightingStore {
    /// An in-memory store with sample sightings, for previews.
    public static let mockSightingStore: SightingStore = {
        let store = SightingStore(inMemory: true)
        let context = store.container.mainContext
        let samples: [(breed: String, latitude: Double, longitude: Double, color: UIColor)] = [
            ("Beagle", 40.7829, -73.9654, .systemOrange),
            ("Pug", 40.7484, -73.9857, .systemBrown),
            ("Siamese", 40.6782, -73.9442, .systemTeal),
        ]
        for (index, sample) in samples.enumerated() {
            let pet = IdentifiedPet(breed: sample.breed, confidence: 0.9, photo: samplePhoto(sample.color))
            context.insert(Sighting(
                pet: pet,
                date: .now.addingTimeInterval(Double(-index) * 3600),
                location: CLLocationCoordinate2D(latitude: sample.latitude, longitude: sample.longitude)
            ))
        }
        return store
    }()

    /// A plain coloured square, standing in for a real photo.
    private static func samplePhoto(_ color: UIColor) -> Data {
        UIGraphicsImageRenderer(size: CGSize(width: 400, height: 400)).jpegData(withCompressionQuality: 0.8) { context in
            color.setFill()
            context.fill(CGRect(x: 0, y: 0, width: 400, height: 400))
        }
    }
}
#endif
