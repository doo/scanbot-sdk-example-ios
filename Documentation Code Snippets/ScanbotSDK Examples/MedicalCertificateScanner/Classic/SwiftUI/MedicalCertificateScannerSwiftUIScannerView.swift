// @Tag("Custom UI Example")
import SwiftUI
import ScanbotSDK

struct MedicalCertificateScannerSwiftUIScannerView: View {
    @State private var capturedImage: UIImage?
    @State private var errorMessage: String?
    @State private var statusText = "Looking for a medical certificate"

    var body: some View {
        SBSDKMedicalCertificateScannerView(
            configuration: { model in
                let parameters = SBSDKMedicalCertificateScanningParameters()
                parameters.extractCroppedImage = true
                parameters.shouldCropDocument = true
                parameters.recognizePatientInfoBox = true
                parameters.recognizeBarcode = true
                parameters.preprocessInput = false
                model.configuration.scannerConfiguration = parameters
            },
            cameraPermissionDeniedContent: {
                AnyView(Text("Enable camera access in Settings to scan medical certificates."))
            },
            onScan: { capturedImage = try? $0.croppedImage?.toUIImage() },
            onFailure: { errorMessage = $0.localizedDescription },
            onStateChange: { state in statusText = "Scanner state: \(state)" },
            shouldScanMedicalCertificate: { capturedImage == nil }
        )
        .overlay(alignment: .bottom) {
            VStack {
                Text(statusText)
                if let capturedImage {
                    Image(uiImage: capturedImage).resizable().scaledToFit().frame(height: 200)
                    Button("Scan Again") { self.capturedImage = nil }
                }
                if let errorMessage { Text(errorMessage) }
            }
            .padding()
            .background(.regularMaterial)
        }
    }
}
// @EndTag("Custom UI Example")

#Preview {
    MedicalCertificateScannerSwiftUIScannerView()
}
