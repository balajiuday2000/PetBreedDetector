//
//  SightingsMap.swift
//  Sightings
//
//  Created by Balaji Udayakumar on 12/15/26.
//

import MapKit
import SwiftData
import SwiftUI

struct SightingsMap: View {
    @Query(sort: \Sighting.date, order: .reverse) private var sightings: [Sighting]
    @State private var position: MapCameraPosition = .automatic

    var body: some View {
        let located = sightings.filter { $0.coordinate != nil }
        Map(position: $position) {
            ForEach(located) { sighting in
                if let coordinate = sighting.coordinate {
                    Annotation(sighting.breed, coordinate: coordinate) {
                        SightingThumbnail(photo: sighting.photo, maxPixelSize: 120)
                            .frame(width: 40, height: 40)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(.white, lineWidth: 2))
                            .shadow(radius: 2)
                    }
                }
            }
            UserAnnotation()
        }
        .mapControls {
            MapUserLocationButton()
            MapCompass()
        }
        .overlay {
            if located.isEmpty {
                ContentUnavailableView(
                    String(localized: "No locations yet", bundle: .module),
                    systemImage: "map",
                    description: Text("Sightings saved with a location appear here as pins.", bundle: .module)
                )
                .background(.regularMaterial)
            }
        }
    }
}

