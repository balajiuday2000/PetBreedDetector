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
    private typealias Sample = (breed: String, latitude: Double, longitude: Double, photo: Data)

    public static let mockSightingStore: SightingStore = {
        let store = SightingStore(inMemory: true)
        let context = store.container.mainContext

        for (index, sample) in getSamples().enumerated() {
            context.insert(Sighting(
                pet: IdentifiedPet(breed: sample.breed, confidence: 0.9, photo: sample.photo),
                date: .now.addingTimeInterval(Double(-index) * 3600),
                location: CLLocationCoordinate2D(latitude: sample.latitude, longitude: sample.longitude)
            ))
        }
        return store
    }()
    
    private static func getSamples() -> [Sample] {
        [
            ("Beagle", 40.7829, -73.9654, UIImage(named: "beagle")!.jpegData(compressionQuality: 0.8)!),
            ("Pug", 40.7484, -73.9857, UIImage(named: "pug")!.jpegData(compressionQuality: 0.8)!),
            ("Siamese", 40.6782, -73.9442, UIImage(named: "siamese")!.jpegData(compressionQuality: 0.8)!),
        ]
    }
}
#endif
