// @Tag("Custom UI Example")
import SwiftUI
import ScanbotSDK

struct MRZScannerSwiftUIScannerView: View {
    @State private var result: SBSDKMRZScannerResult?
    @State private var errorMessage: String?
    @State private var isScanning = true

    var body: some View {
        SBSDKMRZScannerView(
            configuration: { model in
                let configuration = SBSDKMRZScannerConfiguration()
                configuration.enableDetection = true
                configuration.frameAccumulationConfiguration.maximumNumberOfAccumulatedFrames = 3
                configuration.frameAccumulationConfiguration.minimumNumberOfRequiredFramesWithEqualScanningResult = 2
                configuration.incompleteResultHandling = .accept
                model.configuration.scannerConfiguration = configuration
            },
            cameraPermissionDeniedContent: { AnyView(Text("Enable camera access in Settings to scan MRZ documents.")) },
            onScan: { result = $0 },
            onFailure: { errorMessage = $0.localizedDescription },
            shouldScanMRZ: { isScanning }
        )
        .overlay(alignment: .bottom) {
            VStack {
                Toggle("Scan MRZ documents", isOn: $isScanning)
                if let errorMessage { Text(errorMessage) }
            }
            .padding()
            .background(.regularMaterial)
        }
    }
}
// @EndTag("Custom UI Example")

#Preview {
    MRZScannerSwiftUIScannerView()
}
