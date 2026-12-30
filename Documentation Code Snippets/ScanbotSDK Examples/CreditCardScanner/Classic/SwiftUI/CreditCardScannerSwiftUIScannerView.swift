// @Tag("Custom UI Example")
import SwiftUI
import ScanbotSDK

struct CreditCardScannerSwiftUIScannerView: View {
    @State private var result: SBSDKCreditCardScanningResult?
    @State private var errorMessage: String?
    @State private var isScanning = true

    var body: some View {
        SBSDKCreditCardScannerView(
            configuration: { model in
                let configuration = SBSDKCreditCardScannerConfiguration()
                configuration.requireExpiryDate = false
                configuration.requireCardholderName = false
                configuration.returnCreditCardImage = true
                model.configuration.scannerConfiguration = configuration
            },
            cameraPermissionDeniedContent: { AnyView(Text("Enable camera access in Settings to scan credit cards.")) },
            onScan: { result = $0 },
            onFailure: { errorMessage = $0.localizedDescription },
            shouldScanCreditCard: { isScanning }
        )
        .overlay(alignment: .bottom) {
            VStack {
                Toggle("Scan credit cards", isOn: $isScanning)
                if let errorMessage { Text(errorMessage) }
            }
            .padding()
            .background(.regularMaterial)
        }
    }
}
// @EndTag("Custom UI Example")

#Preview {
    CreditCardScannerSwiftUIScannerView()
}
