//
//  SightingsView.swift
//  Sightings
//
//  Created by Balaji Udayakumar on 12/15/26.
//

import SwiftUI

public struct SightingsView: View {
    private enum Mode: Hashable {
        case list
        case map
    }

    private let store: SightingStore
    @State private var mode: Mode = .list
    
    public init(store: SightingStore) {
        self.store = store
    }
    
    public var body: some View {
        NavigationStack {
            Group {
                switch mode {
                case .list: SightingsList()
                case .map: SightingsMap()
                }
            }
            .navigationTitle(String(localized: "Sightings", bundle: .module))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Picker(selection: $mode) {
                        Text("List", bundle: .module).tag(Mode.list)
                        Text("Map", bundle: .module).tag(Mode.map)
                    } label: {
                        Text("Display", bundle: .module)
                    }
                    .pickerStyle(.segmented)
                    .fixedSize()
                }
            }
        }
        .modelContainer(store.container)
    }
}
