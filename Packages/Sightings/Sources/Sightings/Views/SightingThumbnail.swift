//
//  SightingThumbnail.swift
//  Sightings
//
//  Created by Balaji Udayakumar on 12/15/26.
//

import ImageIO
import SwiftUI

struct SightingThumbnail: View {
    let photo: Data
    var maxPixelSize: Int = 200
    @State private var image: UIImage?

    var body: some View {
        ZStack {
            Rectangle().fill(.quaternary)
            if let image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            }
        }
        .task(id: photo) {
            image = await Self.thumbnail(from: photo, maxPixelSize: maxPixelSize)
        }
    }
    
    @concurrent
    private static func thumbnail(from data: Data, maxPixelSize: Int) async -> UIImage? {
        guard let source = CGImageSourceCreateWithData(data as CFData, nil) else { return nil }
        let options: [CFString: Any] = [
            kCGImageSourceCreateThumbnailFromImageAlways: true,
            kCGImageSourceCreateThumbnailWithTransform: true,
            kCGImageSourceThumbnailMaxPixelSize: maxPixelSize,
        ]
        guard let cgImage = CGImageSourceCreateThumbnailAtIndex(source, 0, options as CFDictionary) else {
            return nil
        }
        return UIImage(cgImage: cgImage)
    }
}
