//
//  ClassicUIScannerSwiftUIView.swift
//  ScanbotSDK Examples
//

import SwiftUI
// @Tag("Common Custom UI configurations example")
import ScanbotSDK

struct ClassicUIScannerSwiftUIView: View {

    var body: some View {
        SBSDKDocumentScannerView(
            configuration: { viewModel in
                applyGeneralConfiguration(of: viewModel)
                applyZoomConfiguration(of: viewModel)
                applyEnergyConfiguration(of: viewModel)
                applyViewFinderConfiguration(of: viewModel)
            },
            onScan: { documentImage, originalImage, result, autoSnapped in

                // Process the detected document.

                // Convert ImageRef to UIImage if needed.
                let documentUIImage = try? documentImage.toUIImage()
            },
            onFailure: { error in
                // Handle the error.
                print("Error scanning document: \(error.localizedDescription)")
            }
        )
    }

    func applyGeneralConfiguration(of viewModel: SBSDKDocumentScannerViewModel) {

        // General scanner behavior lives on the view model's configuration. Timings, motion and video
        // settings are set directly on it — no configuration snapshot to read/modify/write.
        viewModel.configuration.userInterface.minimumTimeWithoutDeviceMotionBeforeDetection = 0.5

        // Camera-session-level settings live on `viewModel.camera`. Setting the keep-alive timeout
        // to `.greatestFiniteMagnitude` keeps the camera session alive until the view model is
        // deallocated.
        viewModel.camera.keepAliveTimeout = .greatestFiniteMagnitude
    }

    func applyZoomConfiguration(of viewModel: SBSDKDocumentScannerViewModel) {

        // Zooming is a camera-session feature and is configured on `viewModel.camera`. Set gestures
        // and discrete zoom steps directly — changes take effect immediately.
        let camera = viewModel.camera
        camera.isZoomingEnabled = true
        camera.isPinchToZoomEnabled = true
        camera.isDoubleTapToZoomEnabled = true
        // Zoom steps define the discrete stops used by double-tap zooming and constrain the
        // effective zoom range. The first entry is the minimum, the last entry the maximum.
        camera.zoomSteps = [1.0, 12.0]
    }

    func applyEnergyConfiguration(of viewModel: SBSDKDocumentScannerViewModel) {

        // Energy-saving behavior (detection rates, inactivity timeout) lives on the view model's
        // user-interface sub-configuration and can be tweaked live.
        let userInterface = viewModel.configuration.userInterface
        userInterface.isEnergySavingEnabled = true
        userInterface.inactivityTimeout = 10.0
        userInterface.detectionRate = 60
        userInterface.energySaveDetectionRate = 5
    }

    func applyViewFinderConfiguration(of viewModel: SBSDKDocumentScannerViewModel) {

        // The view finder lives on the view model's view-finder sub-configuration. Toggle it on, change its
        // aspect ratio and appearance — SwiftUI-backed classic UI updates automatically.
        let viewFinder = viewModel.configuration.viewFinder
        viewFinder.isViewFinderEnabled = true
        viewFinder.aspectRatio = SBSDKAspectRatio(width: 8.0, height: 5.0)
        viewFinder.lineColor = UIColor.white.withAlphaComponent(0.85)
    }
}

#Preview {
    ClassicUIScannerSwiftUIView()
}
// @EndTag("Common Custom UI configurations example")
