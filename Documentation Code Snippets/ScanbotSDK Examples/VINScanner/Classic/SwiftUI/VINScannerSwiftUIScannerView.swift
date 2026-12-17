// @Tag("Custom UI Example")
import SwiftUI
import ScanbotSDK

struct VINScannerSwiftUIScannerView: View {
    @State private var scannedVIN = ""
    @State private var errorMessage: String?
    @State private var isScanning = true

    var body: some View {
        SBSDKVINScannerView(
            configuration: { model in
                model.configuration.scannerConfiguration.extractVINFromBarcode = true
            },
            cameraPermissionDeniedContent: { AnyView(Text("Enable camera access in Settings to scan VINs.")) },
            onScan: { result in
                if result.barcodeResult.status == .success && !result.barcodeResult.extractedVIN.isEmpty {
                    scannedVIN = result.barcodeResult.extractedVIN
                } else if result.textResult.validationSuccessful && !result.textResult.rawText.isEmpty {
                    scannedVIN = result.textResult.rawText
                }
            },
            onFailure: { errorMessage = $0.localizedDescription },
            shouldScanVIN: { isScanning }
        )
        .overlay(alignment: .bottom) {
            VStack {
                Toggle("Scan VINs", isOn: $isScanning)
                Text(errorMessage ?? scannedVIN)
            }
            .padding()
            .background(.regularMaterial)
        }
    }
}
// @EndTag("Custom UI Example")

#Preview {
    VINScannerSwiftUIScannerView()
}
