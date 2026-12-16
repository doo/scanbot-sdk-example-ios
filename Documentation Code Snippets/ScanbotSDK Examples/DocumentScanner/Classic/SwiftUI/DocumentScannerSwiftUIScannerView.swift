//
//  DocumentScannerSwiftUIScannerView.swift
//  ScanbotSDK Examples
//
//  Pure-SwiftUI counterpart of `DocumentScannerViewController`.
//

import SwiftUI
// @Tag("Custom Scanner")
import ScanbotSDK

struct DocumentScannerSwiftUIScannerView: View {

    // The last scanned result, shown as a simple text overlay.
    @State private var resultText: String?

    var body: some View {
        ZStack(alignment: .bottom) {

            // `SBSDKDocumentScannerView` creates and owns the scanner model. It is the SwiftUI equivalent of the
            // Classic UI `SBSDKDocumentScannerViewController`.
            SBSDKDocumentScannerView(
                configuration: { model in
                    model.configuration.straighteningParameters.straighteningMode = .straighten
                },
                // Receives the scanned document. This replaces `SBSDKDocumentScannerViewControllerDelegate`.
                onScan: { documentImage, originalImage, result, autoSnapped in

                    // Process the detected document.

                    // Convert ImageRef to UIImage if needed.
                    let documentUIImage = try? documentImage.toUIImage()
                    resultText = "Auto-snapped: \(autoSnapped ? "Yes" : "No")"
                },
                onFailure: { error in
                    // Handle the error.
                    print("Error scanning document: \(error.localizedDescription)")
                }
            )

            if let resultText {
                Text(resultText)
                    .padding()
                    .background(.black.opacity(0.6))
                    .foregroundColor(.white)
                    .cornerRadius(8)
                    .padding()
            }
        }
    }
}

#Preview {
    DocumentScannerSwiftUIScannerView()
}
// @EndTag("Custom Scanner")
