# BreedDetector

An iOS app that identifies the breed of dogs and cats you spot out and about. Take a photo, see the most likely breeds with their confidence, read about a breed on Wikipedia and keep a log of your sightings on a map.

Breed identification runs entirely on the device with Core ML and Vision.

## Features

- **Identify breeds** from the camera or the photo library. Vision finds the pet in the photo and a Core ML model classifies just that region, showing the top three breeds.
- **Breed details** in an in-app web view, opened from any result.
- **Sightings log** of the pets you save, with photo, date and location, shown as a list or as pins on a map.
- **Localized** in English and Spanish.

## Requirements

- Xcode 26 or later (Swift 6.2)
- iOS 18 or later
- A physical iPhone to use the camera. The simulator works with library photos.

## Architecture

The app target is a thin shell. Each feature is a local Swift package with a single public entry point and features never depend on each other.

```
BreedDetector (app shell: tabs, permissions, wiring)
 ├── BreedDetection ──┐
 └── Sightings ───────┴──> PetCore
```

| Module | Responsibility | Public API |
|---|---|---|
| **BreedDetection** | Camera and photo picking, pet detection, breed classification, breed details | `BreedScannerView(onSave:)` |
| **Sightings** | Storing sightings with SwiftData, capturing location, list and map screens | `SightingsStore`, `SightingsView(store:)` |
| **PetCore** | Types shared between features | `IdentifiedPet` |

Features communicate through the app shell. The scanner reports a saved pet through a closure and the shell forwards it to the sightings store. 
`BreedDetection` doesn't know `Sightings` exists and `Sightings` doesn't know where pets come from. Either can be replaced, or run on its own, without changing the other.

## Project structure

```
BreedDetector/
├── BreedDetector.xcodeproj
├── BreedDetector/                   App shell
│   ├── BreedDetectorApp.swift
│   └── Resources/
└── Packages/
    ├── BreedDetection/
    │   ├── Package.swift
    │   └── Sources/BreedDetection/
    ├── Sightings/
    │   ├── Package.swift
    │   └── Sources/Sightings/
    └── PetCore/
        ├── Package.swift
        └── Sources/PetCore/
```
