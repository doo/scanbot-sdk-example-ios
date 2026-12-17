import SwiftUI
import ScanbotSDK

struct BarcodeScannerCustomUISwiftUIView: View {
    @Environment(\.openURL) private var openURL

    // Control whether the scanner should detect barcodes.
    @State private var isScanning = true

    // Store the scanned barcodes and any error for presentation.
    @State private var scannedBarcodes: [SBSDKBarcodeItem] = []
    @State private var errorMessage: String?
    @State private var flashButton = AnyView(EmptyView())

    var body: some View {
        // SwiftUI retains the scanner model across updates to this view.
        SBSDKBarcodeScannerView(
            configuration: { model in
                // Customize the created model. Leave camera and processing at their defaults.

                // Scan all supported barcode formats.
                model.configuration.scannerConfiguration = SBSDKBarcodeScannerConfiguration(barcodeFormatConfigurations: [
                    SBSDKBarcodeFormatCommonConfiguration(formats: SBSDKBarcodeFormats.all)
                ])

                // Enable barcode image extraction.
                model.configuration.scannerConfiguration.returnBarcodeImage = true

                // Delay the first scan by one second.
                model.configuration.userInterface.initialScanDelay = 1.0

                // Enable a red view finder with a 2:1 aspect ratio.
                model.configuration.viewFinder.isViewFinderEnabled = true
                model.configuration.viewFinder.aspectRatio = SBSDKAspectRatio(width: 2, height: 1)
                model.configuration.viewFinder.lineColor = .red

                // Connect custom controls once the model has been created.
                flashButton = AnyView(BarcodeScannerFlashButton(camera: model.camera))
            },
            cameraPermissionDeniedContent: {
                // Provide custom content for denied or restricted camera access.
                AnyView(cameraPermissionDeniedContent)
            },
            onScan: { barcodes in
                // Store the results and pause detection while they are displayed.
                scannedBarcodes = barcodes
                isScanning = false
            },
            onFailure: { error in
                // Present scanning errors in an alert. Construction errors appear in the view.
                errorMessage = error.localizedDescription
            },
            // Decide whether the next camera frame should be scanned.
            shouldScanBarcodes: { isScanning },
            filterBarcodes: { barcodes in
                // Filter detections before they are delivered to onScan.
                barcodes.filter { !$0.text.isEmpty }
            }
        )
        // Place camera controls using ordinary SwiftUI layout.
        .overlay(alignment: .topTrailing) {
            flashButton
        }
        // Display results above the scanner preview.
        .overlay(alignment: .bottom) { resultOverlay }
        // Show an alert when an error message is available.
        .alert("Barcode scanner error", isPresented: isErrorPresented) {
            errorAlertActions
        } message: {
            errorAlertMessage
        }
    }

    @ViewBuilder
    private var cameraPermissionDeniedContent: some View {
        VStack(spacing: 16) {
            Text("Camera access denied")
                .font(.headline)
            Button("Open Settings") {
                // Let the user change camera permission in the app's Settings.
                if let url = URL(string: UIApplication.openSettingsURLString) {
                    openURL(url)
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemBackground))
    }

    @ViewBuilder
    private var resultOverlay: some View {
        // Show the scanned values and offer to resume scanning.
        if !scannedBarcodes.isEmpty {
            VStack(spacing: 12) {
                ForEach(scannedBarcodes.indices, id: \.self) { index in
                    Text(scannedBarcodes[index].text)
                }
                Button("Scan Again") {
                    // Clear the previous results and enable detection again.
                    scannedBarcodes = []
                    isScanning = true
                }
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color(.systemBackground))
        }
    }

    private var isErrorPresented: Binding<Bool> {
        // Present the alert while an error exists and clear it on dismissal.
        Binding(
            get: { errorMessage != nil },
            set: { if !$0 { errorMessage = nil } }
        )
    }

    private var errorAlertActions: some View {
        Button("OK", role: .cancel) { errorMessage = nil }
    }

    private var errorAlertMessage: some View {
        Text(errorMessage ?? "")
    }
}

private struct BarcodeScannerFlashButton: View {
    // Observe only the camera to update flash availability and state.
    @ObservedObject var camera: SBSDKCameraModel

    var body: some View {
        Button {
            camera.isTorchLightEnabled.toggle()
        } label: {
            Image(systemName: camera.isTorchLightEnabled ? "bolt.fill" : "bolt.slash.fill")
                .frame(width: 44, height: 44)
                .background(Color(.systemBackground))
        }
        .accessibilityLabel(camera.isTorchLightEnabled ? "Turn flash off" : "Turn flash on")
        .disabled(!camera.isTorchAvailable)
        .padding()
    }
}
