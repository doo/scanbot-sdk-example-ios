// @Tag("Custom UI Example")
import SwiftUI
import ScanbotSDK

struct TextPatternScannerSwiftUIScannerView: View {
    @State private var result: SBSDKTextPatternScannerResult?
    @State private var errorMessage: String?
    @State private var isScanning = true

    var body: some View {
        SBSDKTextPatternScannerView(
            cameraPermissionDeniedContent: { AnyView(Text("Enable camera access in Settings to scan text.")) },
            onScan: { result = $0 },
            onFailure: { errorMessage = $0.localizedDescription },
            shouldScanTextPattern: { isScanning }
        )
        .overlay(alignment: .bottom) {
            VStack {
                Toggle("Scan text", isOn: $isScanning)
                if let errorMessage { Text(errorMessage) }
            }
            .padding()
            .background(.regularMaterial)
        }
    }
}
// @EndTag("Custom UI Example")

#Preview {
    TextPatternScannerSwiftUIScannerView()
}
