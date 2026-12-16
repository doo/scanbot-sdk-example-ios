// @Tag("Custom UI Example")
import SwiftUI
import ScanbotSDK

struct DocumentDataExtractorSwiftUIScannerView: View {
    @State private var result: SBSDKDocumentDataExtractionResult?
    @State private var errorMessage: String?
    @State private var isExtracting = true
    @State private var sourceImageSize = CGSize.zero

    var body: some View {
        SBSDKDocumentDataExtractorView(
            configuration: { model in
                let acceptedTypes = [
                    SBSDKDocumentsModelConstants.deIdCardFrontDocumentType,
                    SBSDKDocumentsModelConstants.deIdCardBackDocumentType,
                    SBSDKDocumentsModelConstants.dePassportDocumentType,
                    SBSDKDocumentsModelConstants.europeanDriverLicenseFrontDocumentType,
                    SBSDKDocumentsModelConstants.europeanDriverLicenseBackDocumentType
                ]
                let excludedTypes = [
                    SBSDKDocumentsModelConstants.mrzGenderFieldNormalizedName,
                    SBSDKDocumentsModelConstants.mrzIssuingAuthorityFieldNormalizedName,
                    SBSDKDocumentsModelConstants.deIdCardFrontNationalityFieldNormalizedName
                ]
                let configuration = SBSDKDocumentDataExtractorConfiguration(
                    fieldExcludeList: excludedTypes,
                    configurations: [SBSDKDocumentDataExtractorCommonConfiguration(
                        acceptedDocumentTypes: acceptedTypes)]
                )
                configuration.returnCrops = true
                model.configuration.scannerConfiguration = configuration
                model.camera.isTorchLightEnabled = false
                model.configuration.viewFinder.isViewFinderEnabled = true
                model.configuration.viewFinder.lineColor = .red
                model.configuration.viewFinder.backgroundColor = .red.withAlphaComponent(0.1)
                model.configuration.viewFinder.lineWidth = 2
                model.configuration.viewFinder.lineCornerRadius = 8
            },
            cameraPermissionDeniedContent: { AnyView(Text("Enable camera access in Settings to extract document data.")) },
            onExtract: { result, image in
                self.result = result
                sourceImageSize = image.imageSize
            },
            onFailure: { errorMessage = $0.localizedDescription },
            shouldExtract: { isExtracting }
        )
        .overlay(alignment: .bottom) {
            VStack {
                Toggle("Extract document data", isOn: $isExtracting)
                if sourceImageSize != .zero {
                    Text("Source image: \(Int(sourceImageSize.width)) × \(Int(sourceImageSize.height))")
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
    DocumentDataExtractorSwiftUIScannerView()
}
