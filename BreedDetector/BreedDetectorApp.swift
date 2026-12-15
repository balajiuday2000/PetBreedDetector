//
//  BreedDetectorApp.swift
//  BreedDetector
//
//  Created by Balaji Udayakumar on 10/6/26.
//

import BreedDetection
import Sightings
import SwiftUI

@main
struct BreedDetectorApp: App {
    @State private var store: SightingStore = SightingStore()

    var body: some Scene {
        WindowGroup {
            TabView {
                Tab("Scan", systemImage: "camera.viewfinder") {
                    BreedScannerView { pet in
                        Task { await store.add(pet) }
                    }
                }
                Tab("Sightings", systemImage: "map") {
                    SightingsView(store: store)
                }
            }
        }
    }
}
