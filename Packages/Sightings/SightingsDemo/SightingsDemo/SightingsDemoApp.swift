//
//  SightingsDemoApp.swift
//  SightingsDemo
//
//  Created by Balaji Udayakumar on 12/16/26.
//

import Sightings
import SwiftUI

@main
struct SightingsDemoApp: App {
    @State private var store: SightingStore = .mockSightingStore
    
    var body: some Scene {
        WindowGroup {
            SightingsView(store: store)
        }
    }
}
