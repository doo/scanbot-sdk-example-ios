//
//  BarcodeScannerSwiftUIScannerView.swift
//  ScanbotSDK Examples
//
//  Pure-SwiftUI counterpart of `BarcodeScannerViewController`.
//

import SwiftUI
// @Tag("Barcode scanner")
import ScanbotSDK

struct BarcodeScannerSwiftUIScannerView: View {

    // The variable to indicate whether you want the scanner to detect barcodes or not.
    @State private var shouldDetectBarcodes = true

    var body: some View {

        // `SBSDKBarcodeScannerView` creates and owns the scanner model. It is the SwiftUI equivalent of the
        // Classic UI `SBSDKBarcodeScannerViewController`.
        SBSDKBarcodeScannerView(
            configuration: { model in

                // The barcode formats to be scanned.
                let formatsToDetect = SBSDKBarcodeFormats.all

                // Create an instance of `SBSDKBarcodeFormatCommonConfiguration`.
                let formatConfiguration = SBSDKBarcodeFormatCommonConfiguration(formats: formatsToDetect)

                // Create an instance of `SBSDKBarcodeScannerConfiguration`.
                let configuration = SBSDKBarcodeScannerConfiguration(barcodeFormatConfigurations: [formatConfiguration])

                // Enable the barcode image extraction.
                configuration.returnBarcodeImage = true

                model.configuration.scannerConfiguration = configuration

                // Enable the view finder.
                model.configuration.viewFinder.isViewFinderEnabled = true

                // Set the finder's aspect ratio.
                model.configuration.viewFinder.aspectRatio = SBSDKAspectRatio(width: 2, height: 1)

                // Set the finder's minimum insets.
                model.configuration.viewFinder.minimumInset = UIEdgeInsets(top: 100, left: 50, bottom: 100, right: 50)

                // Configure the view finder colors and line properties.
                model.configuration.viewFinder.lineColor = UIColor.red
                model.configuration.viewFinder.backgroundColor = UIColor.red.withAlphaComponent(0.1)
                model.configuration.viewFinder.lineWidth = 2
                model.configuration.viewFinder.lineCornerRadius = 8

                // Set the detection rate.
                model.configuration.userInterface.detectionRate = 5
            },
            // Receives the detected barcodes. This replaces `SBSDKBarcodeScannerViewControllerDelegate`.
            onScan: { barcodes in

                // Process the detected barcodes.
                print(barcodes)

                for code in barcodes {
                    // Get the source image.
                    let sourceImage = try? code.sourceImage?.toUIImage()
                }
            },
            onFailure: { error in
                // Handle the error.
                print("Error scanning barcode: \(error.localizedDescription)")
            },
            // Implement this to pause the detection (e.g. when showing the results).
            shouldScanBarcodes: { shouldDetectBarcodes }
        )
    }
}

#Preview {
    BarcodeScannerSwiftUIScannerView()
}
// @EndTag("Barcode scanner")
