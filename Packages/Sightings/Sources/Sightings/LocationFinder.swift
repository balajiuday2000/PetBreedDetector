//
//  LocationFinder.swift
//  Sightings
//
//  Created by Balaji Udayakumar on 12/15/26.
//

import CoreLocation

enum LocationFinder {
    static func currentLocation(timeout: Duration = .seconds(10)) async -> CLLocationCoordinate2D? {
        let session = CLServiceSession(authorization: .whenInUse)
        defer {
            session.invalidate()
        }
        
        return await withTaskGroup(of: CLLocationCoordinate2D?.self) { group in
            group.addTask {
                do {
                    for try await update in CLLocationUpdate.liveUpdates() {
                        if let location = update.location {
                            return location.coordinate
                        }
                        if update.authorizationDenied || update.authorizationDeniedGlobally {
                            return nil
                        }
                    }
                } catch {}
                return nil
            }
            group.addTask {
                try? await Task.sleep(for: timeout)
                return nil
            }

            let first = await group.next() ?? nil
            group.cancelAll()
            return first
        }
    }
}
