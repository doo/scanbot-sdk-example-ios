//
//  EHICExtractorSwiftUIView.swift
//  ScanbotSDK Examples
//

import SwiftUI
import ScanbotSDK

struct EHICExtractorSwiftUIView: View {

    var body: some View {
        SBSDKDocumentDataExtractorView(
            configuration: { model in

                // Create the default configuration.
                let ehicConfiguration = SBSDKEuropeanHealthInsuranceCardConfiguration()

                // Modify the configuration to your needs.

                // Although optional, you can set the expected country if needed.
                // If this is set, then the validation rules for the given country are used.
                // If the expected country cannot be inferred or the inferred country doesn't match
                // the given country, the result will be IncompleteValidation.
                ehicConfiguration.expectedCountry = .germany
                
                let configuration = SBSDKDocumentDataExtractorConfiguration(
                    configurations: [ehicConfiguration]
                )

                model.configuration.scannerConfiguration = configuration
            },
            // Receives the result of every processed frame, including invalid ones.
            onExtract: { result, image in
                // Process the result.

                // Get the status.
                let status = result.status

                // Only continue when the SDK reports a successful extraction.
                guard status == .ok || status == .okButInvalidDocument || status == .okButLowConfidenceResults else { return }

                // Get the detection result.
                let detectionResult = result.documentDetectionResult

                // Get the cropped image.
                let croppedImage = try? result.croppedImage?.toUIImage()

                // Access the document's fields directly by iterating over them.
                if let fields = result.document?.fields.compactMap({ "\($0.type.displayText ?? ""): \($0.value?.text ?? "")" }) {
                    print(fields.joined(separator: "\n"))
                }
            },
            onFailure: { error in
                // Handle the error.
                print("Error extracting EHIC data: \(error.localizedDescription)")
            }
        )
    }
}

#Preview {
    EHICExtractorSwiftUIView()
}
