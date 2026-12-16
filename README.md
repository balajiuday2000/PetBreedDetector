# PawSpot

An iOS app that identifies the breed of dogs and cats you spot out and about. Take a photo, see the most likely breeds with their confidence, read about a breed on Wikipedia and keep a log of your sightings on a map.

Breed identification runs entirely on the device with Core ML and Vision.

| Scanning | Sighting |
|----------|----------|
| <img width="120" height="200" alt="Simulator Screenshot - iPhone 17 Pro - 2026-12-15 at 18 00 21" src="https://github.com/user-attachments/assets/14867637-36e1-40a2-87d0-ff56c9325d9b" /> <img width="120" height="200" alt="Simulator Screenshot - iPhone 17 Pro - 2026-12-15 at 18 00 26" src="https://github.com/user-attachments/assets/dc0596d4-83e9-4740-967c-64f7588559a1" /> <img width="120" height="200" alt="Simulator Screenshot - iPhone 17 Pro - 2026-12-15 at 18 03 35" src="https://github.com/user-attachments/assets/0352b524-63ff-4c78-9c42-7de7ae5e2a55" /> <img width="120" height="200" alt="Simulator Screenshot - iPhone 17 Pro - 2026-12-15 at 18 03 44" src="https://github.com/user-attachments/assets/313a9271-216c-4cd6-b72a-2778f129a704" /> | <img width="120" height="200" alt="Simulator Screenshot - iPhone 17 Pro - 2026-12-15 at 18 03 54" src="https://github.com/user-attachments/assets/26bb77b5-6577-4201-9035-29d80350ba42" /> <img width="120" height="200" alt="Simulator Screenshot - iPhone 17 Pro - 2026-12-15 at 18 04 05" src="https://github.com/user-attachments/assets/8a4e309f-daf1-4f48-b694-a23b37d20159" /> <img width="120" height="200" alt="Simulator Screenshot - iPhone 17 Pro - 2026-12-15 at 18 04 33" src="https://github.com/user-attachments/assets/e1053d1d-35c7-44be-bc2a-5823796ac1cc" /> |








## Features

- **Identify breeds** from the camera or the photo library. Vision finds the pet in the photo and a Core ML model classifies just that region, showing the top three breeds.
- **Breed details** in an in-app web view, opened from any result.
- **Sightings log** of the pets you save, with photo, date and location, shown as a list or as pins on a map.
- **Localized** in English and Spanish.
- **Sightings demo app** that runs the Sightings feature on its own with sample data, for developing / previewing the list and map without the scanner.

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

Features communicate through the app shell. The scanner reports a saved pet through a closure and the shell forwards it to the sightings store. `BreedDetection` doesn't know `Sightings` exists and `Sightings` doesn't know where pets come from. Either can be replaced, or run on its own, without changing the other.

## Project structure

```
BreedDetector/
├── BreedDetector.xcworkspace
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
    │   ├── Sources/Sightings/
    │   └── SightingsDemo/           Standalone Demo app
    └── PetCore/
        ├── Package.swift
        └── Sources/PetCore/
```
