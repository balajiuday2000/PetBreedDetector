//
//  BreedDetailSheet.swift
//  BreedDetection
//
//  Created by Balaji Udayakumar on 12/14/26.
//

import SwiftUI
import WebKit

fileprivate struct BreedWebView: UIViewRepresentable {
    let url: URL

    func makeUIView(context: Context) -> some UIView {
        let webView = WKWebView()
        webView.allowsBackForwardNavigationGestures = true
        webView.load(URLRequest(url: url))
        return webView
    }
    
    func updateUIView(_ uiView: UIViewType, context: Context) {}
}

struct BreedDetailSheet: View {
    @Environment(\.dismiss) private var dismiss
    let breed: BreedPrediction

    var body: some View {
        NavigationStack {
            Group {
                if let url = breed.detailsURL {
                    BreedWebView(url: url)
                        .ignoresSafeArea(edges: .bottom)
                } else {
                    ContentUnavailableView("No details available", systemImage: "wifi.slash")
                }
            }
            .navigationTitle(breed.breed)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}
