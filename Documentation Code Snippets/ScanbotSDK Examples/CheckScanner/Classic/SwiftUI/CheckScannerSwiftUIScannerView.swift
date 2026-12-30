// @Tag("Custom UI Example")
import SwiftUI
import ScanbotSDK

struct CheckScannerSwiftUIScannerView: View {
    @State private var statusText = ""
    @State private var capturedImage: UIImage?
    @State private var errorMessage: String?
    @State private var captureHighResolution = true

    var body: some View {
        SBSDKCheckScannerView(
            configuration: { model in
                model.configuration.scannerConfiguration = SBSDKCheckScannerConfiguration(
                    documentDetectionMode: .detectAndCropDocument)
                model.configuration.acceptedCheckTypes = [.usaCheck, .uaeCheck, .fraCheck, .isrCheck,
                                                         .kwtCheck, .ausCheck, .indCheck, .canCheck]
            },
            cameraPermissionDeniedContent: { AnyView(Text("Enable camera access in Settings to scan checks.")) },
            onScan: { result, isHighRes in
                capturedImage = try? result.croppedImage?.toUIImage()
                statusText = isHighRes ? "High-resolution check scanned" : "Check scanned"
            },
            onFailure: { errorMessage = $0.localizedDescription },
            onStateChange: { state in
                switch state {
                case .searching: statusText = "Looking for the check"
                case .capturing: statusText = "Capturing the check"
                case .energySaving: statusText = "Energy saving mode"
                case .paused: statusText = "Recognition paused"
                @unknown default: statusText = ""
                }
            },
            shouldScanCheck: { capturedImage == nil },
            shouldCaptureHighResImage: { _ in captureHighResolution }
        )
        .overlay(alignment: .top) {
            VStack {
                Text(errorMessage ?? statusText)
                Toggle("Capture high-resolution image", isOn: $captureHighResolution)
            }
            .padding()
            .background(.regularMaterial)
        }
        .overlay(alignment: .bottom) {
            if let capturedImage {
                VStack {
                    Image(uiImage: capturedImage).resizable().scaledToFit().frame(height: 200)
                    Button("Scan Again") { self.capturedImage = nil }
                }
                .padding()
                .background(.regularMaterial)
            }
        }
    }
}
// @EndTag("Custom UI Example")

#Preview {
    CheckScannerSwiftUIScannerView()
}
