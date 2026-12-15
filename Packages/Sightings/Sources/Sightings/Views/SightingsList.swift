//
//  SightingsList.swift
//  Sightings
//
//  Created by Balaji Udayakumar on 12/15/26.
//

import SwiftData
import SwiftUI

struct SightingsList: View {
    @Query(sort: \Sighting.date, order: .reverse) private var sightings: [Sighting]
    @Environment(\.modelContext) private var context

    var body: some View {
        if sightings.isEmpty {
            ContentUnavailableView(
                String(localized: "No sightings yet", bundle: .module),
                systemImage: "pawprint",
                description: Text("Pets you identify and save will appear here.", bundle: .module)
            )
        } else {
            List {
                ForEach(sightings) { sighting in
                    SightingRow(sighting: sighting)
                }
                .onDelete { offsets in
                    for index in offsets {
                        context.delete(sightings[index])
                    }
                }
            }
        }
    }
}


struct SightingRow: View {
    let sighting: Sighting
    var body: some View {
        HStack(spacing: 12) {
            SightingThumbnail(photo: sighting.photo)
                .frame(width: 56, height: 56)
                .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 2) {
                Text(sighting.breed)
                    .font(.headline)
                Text(sighting.date, format: .dateTime.day().month().hour().minute())
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            if sighting.coordinate == nil {
                Image(systemName: "location.slash")
                    .foregroundStyle(.tertiary)
            }
        }
    }
}
