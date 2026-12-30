import SwiftUI
import ScanbotSDK

struct DocumentScannerCustomUISwiftUIView: View {
    @Environment(\.openURL) private var openURL
    @State private var isScanning = true
    @State private var capturedImage: UIImage?
    @State private var errorMessage: String?
    @State private var flashButton = AnyView(EmptyView())
    @State private var detectionText = "Looking for a document"
    @State private var captureStatus = ""

    var body: some View {
        // SwiftUI retains the scanner model across updates to this view.
        SBSDKDocumentScannerView(
            configuration: { model in
                // Customize the created model using its public configuration.
                model.configuration.autoSnappingMode = .enabled
                model.configuration.shouldAnimateDocument = true
                model.configuration.straighteningParameters.straighteningMode = .straighten

                // Connect custom controls before scanning starts.
                flashButton = AnyView(DocumentScannerFlashButton(camera: model.camera))
            },
            cameraPermissionDeniedContent: {
                // Provide custom content for denied or restricted camera access.
                AnyView(cameraPermissionDeniedContent)
            },
            onScan: { documentImage, originalImage, result, autoSnapped in
                // Convert the processed page for display and pause further scanning.
                do {
                    capturedImage = try documentImage.toUIImage()
                    isScanning = false
                    captureStatus = autoSnapped ? "Document captured automatically" : "Document captured manually"
                } catch {
                    errorMessage = error.localizedDescription
                }
            },
            onFailure: { error in
                // Construction failures appear in the scanner; scanning errors use this alert.
                errorMessage = error.localizedDescription
            },
            shouldScanDocument: { isScanning },
            onSampleVideoFrame: { _, result in
                detectionText = result?.status.isOK == true ? "Document ready" : "Adjust the document position"
            },
            onWillSnapImage: { captureStatus = "Capturing document" },
            onFailSnappingImage: { error in
                // Handle still-image capture failures separately from detection failures.
                errorMessage = error?.localizedDescription ?? "Could not capture the document"
                captureStatus = "Capture failed"
            },
            shouldAutoSnapImage: { _ in isScanning },
            polygonConfiguration: { status in
                let color: UIColor = status.isOK ? .systemGreen : .systemOrange
                return SBSDKDocumentScannerPolygonConfiguration(
                    strokeColor: color, strokeWidth: 3, fillColor: color.withAlphaComponent(0.15))
            },
            configureScanningStatusLabel: { label, result in
                label.text = result?.status.isOK == true ? "Hold still to capture" : "Place the document inside the frame"
                label.textColor = .white
                label.backgroundColor = .black.withAlphaComponent(0.7)
            },
            captureAnimationConfiguration: {
                SBSDKDocumentAnimationConfiguration(
                    appearanceDuration: 0.2, displayDuration: 0.3, disappearanceDuration: 0.2,
                    overlayColor: .black.withAlphaComponent(0.5))
            }
        )
        .overlay(alignment: .topTrailing) { flashButton }
        .overlay(alignment: .topLeading) {
            VStack(alignment: .leading) {
                Text(detectionText)
                if !captureStatus.isEmpty { Text(captureStatus) }
            }
            .padding()
            .background(.regularMaterial)
        }
        .overlay(alignment: .bottom) { resultOverlay }
        .animation(.easeInOut(duration: 0.25), value: capturedImage != nil)
        .alert("Document scanner error", isPresented: isErrorPresented) {
            Button("OK", role: .cancel) { errorMessage = nil }
        } message: {
            Text(errorMessage ?? "")
        }
    }

    @ViewBuilder
    private var cameraPermissionDeniedContent: some View {
        VStack(spacing: 16) {
            Text("Camera access denied").font(.headline)
            Button("Open Settings") {
                // Let the user change camera permission in the app's Settings.
                if let url = URL(string: UIApplication.openSettingsURLString) { openURL(url) }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemBackground))
    }

    @ViewBuilder
    private var resultOverlay: some View {
        if let capturedImage {
            VStack(spacing: 12) {
                Image(uiImage: capturedImage)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 200)
                    .accessibilityLabel("Captured document")
                Button("Scan Again") {
                    // Clear the previous page and resume scanning.
                    self.capturedImage = nil
                    captureStatus = ""
                    isScanning = true
                }
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color(.systemBackground))
            .transition(.move(edge: .bottom).combined(with: .opacity))
        }
    }

    private var isErrorPresented: Binding<Bool> {
        Binding(get: { errorMessage != nil }, set: { if !$0 { errorMessage = nil } })
    }
}

private struct DocumentScannerFlashButton: View {
    // Observe the camera so changes from any source update the control.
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
