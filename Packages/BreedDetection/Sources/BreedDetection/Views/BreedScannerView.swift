//
//  BreedScannerView.swift
//  BreedDetection
//
//  Created by Balaji Udayakumar on 12/14/26.
//

import PetCore
import PhotosUI
import SwiftUI

public struct BreedScannerView: View {
    @State private var viewModel: BreedScannerViewModel = BreedScannerViewModel()
    @State private var showCamera: Bool = false
    @State private var pickerItem: PhotosPickerItem?
    @State private var selectedBreed: BreedPrediction?
    
    private var onSave: ((IdentifiedPet) -> Void)?

    public init(onSave: ((IdentifiedPet) -> Void)? = nil) {
        self.onSave = onSave
    }
    
    private var isCameraAvailable: Bool {
        UIImagePickerController.isSourceTypeAvailable(.camera)
    }

    public var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    photos
                    results
                }
                .padding()
            }
            .navigationTitle(String(localized: "Pet Breed", bundle: .module))
            .safeAreaInset(edge: .bottom) { buttons }
            .fullScreenCover(isPresented: $showCamera) {
                CameraPickerController { image in
                    Task { await viewModel.analyze(image) }
                }
                .ignoresSafeArea()
            }
            .sheet(item: $selectedBreed) { breed in
                BreedDetailSheet(breed: breed)
            }
            .onChange(of: pickerItem) { _, item in
                guard let item else { return }
                Task {
                    if let data = try? await item.loadTransferable(type: Data.self),
                    let image = UIImage(data: data) {
                        await viewModel.analyze(image)
                    }
                    pickerItem = nil
                }
            }
        }
    }

    @ViewBuilder
    private var photos: some View {
        if let image = viewModel.image {
            Image(uiImage: image)
                .resizable()
                .scaledToFit()
                .frame(maxHeight: 360)
                .clipShape(RoundedRectangle(cornerRadius: 16))
        } else {
            ContentUnavailableView(
                String(localized: "Spot a pet", bundle: .module),
                systemImage: "pawprint.fill",
                description: Text("Take a photo of a dog or cat to find out its breed.", bundle: .module)
            )
        }
    }

    @ViewBuilder
    private var results: some View {
        switch viewModel.state {
        case .idle:
            EmptyView()
        case .analyzing:
            ProgressView(String(localized: "Identifying breed…", bundle: .module))
        case .failure(let message):
            Label(message, systemImage: "exclamationmark.triangle")
                .foregroundStyle(.secondary)
        case .success(let result):
            VStack(alignment: .leading, spacing: 8) {
                Text("\(result.species.displayName) detected. Tap a breed to learn more.", bundle: .module)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                ForEach(result.predictions) { prediction in
                    HStack(spacing: 8) {
                        Button {
                            selectedBreed = prediction
                        } label: {
                            HStack {
                                Text(prediction.breed)
                                    .font(.headline)
                                Spacer()
                                Text(prediction.confidence, format: .percent.precision(.fractionLength(0)))
                                    .foregroundStyle(.secondary)
                                Image(systemName: "chevron.right")
                                    .foregroundStyle(.tertiary)
                            }
                            .padding()
                            .background(.quaternary, in: RoundedRectangle(cornerRadius: 12))
                        }
                        .buttonStyle(.plain)

                        if let onSave {
                            saveButton(for: prediction)
                        }
                        
                    }
                }
            }
        }
    }
    
    private var buttons: some View {
        HStack(spacing: 12) {
            Button {
                showCamera = true
            } label: {
                Label(String(localized: "Take Photo", bundle: .module), systemImage: "camera.fill")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .disabled(!isCameraAvailable)

            PhotosPicker(selection: $pickerItem, matching: .images) {
                Label(String(localized: "Library", bundle: .module), systemImage: "photo.on.rectangle")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.bordered)
        }
        .controlSize(.large)
        .padding()
        .background(.bar)
    }
    
    private func saveButton(for prediction: BreedPrediction) -> some View {
        let isSaved = viewModel.savedPredictionID == prediction.id
        return Button {
            viewModel.savedPredictionID = prediction.id
            Task {
                if let pet = await viewModel.identifiedPet(for: prediction) {
                    onSave?(pet)
                }
            }
        } label: {
            Image(systemName: isSaved ? "checkmark.circle.fill" : "plus.circle")
                .font(.title2)
        }
        .disabled(viewModel.savedPredictionID != nil)
    }
}

