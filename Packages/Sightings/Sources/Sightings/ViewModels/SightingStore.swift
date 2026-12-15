//
//  SightingStore.swift
//  Sightings
//
//  Created by Balaji Udayakumar on 12/15/26.
//

import Foundation
import PetCore
import SwiftData

@MainActor
public final class SightingStore {
    let container: ModelContainer
    
    public init(inMemory: Bool = false) {
        let configuration = ModelConfiguration(isStoredInMemoryOnly: inMemory)
        do {
            container = try ModelContainer(for: Sighting.self, configurations: configuration)
        } catch {
            fatalError("Couldn't open Sightings database")
        }
    }
    
    public func add(_ pet: IdentifiedPet) async {
        let context = container.mainContext
        let sighting = Sighting(pet: pet)
        context.insert(sighting)
        
        if let location = await LocationFinder.currentLocation(),
           !sighting.isDeleted, sighting.modelContext != nil {
            sighting.latitude = location.latitude
            sighting.longitude = location.longitude
        }

        try? context.save()
    }
}
