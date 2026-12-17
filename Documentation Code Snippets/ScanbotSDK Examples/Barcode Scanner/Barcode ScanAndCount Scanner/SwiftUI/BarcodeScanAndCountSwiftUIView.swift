import SwiftUI
import ScanbotSDK

struct BarcodeScanAndCountSwiftUIView: View {
    @State private var barcodes: [SBSDKBarcodeItem] = []
    @State private var errorMessage: String?
    @State private var statusText = "Ready to scan"

    var body: some View {
        SBSDKBarcodeScanAndCountView(
            configuration: { model in
                let configuration = SBSDKBarcodeScannerConfiguration(barcodeFormatConfigurations: [
                    SBSDKBarcodeFormatCommonConfiguration(formats: SBSDKBarcodeFormats.all)
                ])
                configuration.returnBarcodeImage = true
                model.configuration.scannerConfiguration = configuration
                let style = SBSDKScanAndCountPolygonStyle()
                style.polygonDrawingEnabled = true
                style.polygonColor = UIColor(red: 0, green: 0.81, blue: 0.65, alpha: 0.8)
                style.polygonFillColor = UIColor(red: 0, green: 0.81, blue: 0.65, alpha: 0.2)
                style.lineWidth = 2
                style.cornerRadius = 8
                model.configuration.polygonStyle = style
                model.configuration.captureMode = .capturedImage
            },
            cameraPermissionDeniedContent: { AnyView(Text("Enable camera access in Settings to scan barcodes.")) },
            onScan: {
                barcodes = $0
                statusText = "Captured \($0.count) barcodes"
            },
            onFailure: { errorMessage = $0.localizedDescription },
            onStartScanning: { statusText = "Scanning barcodes" },
            filterBarcodes: { $0.filter { !$0.text.isEmpty } },
            polygonStyle: { code in
                let style = SBSDKScanAndCountPolygonStyle()
                let color: UIColor = code.text.isEmpty ? .systemOrange : .systemGreen
                style.polygonDrawingEnabled = true
                style.polygonColor = color
                style.polygonFillColor = color.withAlphaComponent(0.2)
                style.lineWidth = 2
                style.cornerRadius = 8
                return style
            },
            overlay: { code in
                let label = UILabel()
                label.text = code.text
                label.textColor = .white
                label.backgroundColor = .black.withAlphaComponent(0.7)
                label.textAlignment = .center
                label.sizeToFit()
                return label
            }
        )
        .overlay(alignment: .bottom) {
            VStack {
                Text(statusText)
                ForEach(barcodes.indices, id: \.self) { index in Text(barcodes[index].text) }
                if let errorMessage { Text(errorMessage) }
            }
            .padding()
            .background(.regularMaterial)
        }
    }
}

#Preview {
    BarcodeScanAndCountSwiftUIView()
}
