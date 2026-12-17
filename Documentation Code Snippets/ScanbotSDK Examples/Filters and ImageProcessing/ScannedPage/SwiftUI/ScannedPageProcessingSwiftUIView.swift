//
//  ScannedPageProcessingSwiftUIView.swift
//  ScanbotSDK Examples
//

import SwiftUI
// @Tag("Processing Scanned Page")
import ScanbotSDK

struct ScannedPageProcessingSwiftUIView: View {
    
    var body: some View {
        Text("Scanned Page Processing")
            .task {
                do {
                    try applyFiltersAndRotateScannedPage()
                } catch {
                    print("document loading failed: \(error.localizedDescription)")
                }
            }
    }
    
    func applyFiltersAndRotateScannedPage() throws {
        
        // Retrieve the scanned document.
        let document = try SBSDKScannedDocument.loadDocument(documentUuid: "SOME_SAVED_UUID")
        
        // Retrieve the selected document page.
        let page = try document.page(at: 0)

        // Create the instances of the filters you want to apply.
        let filter1 = SBSDKScanbotBinarizationFilter(outputMode: .antialiased)
        let filter2 = SBSDKBrightnessFilter(brightness: 0.4)

        // Apply individual changes using the properties of the page object.
        // E.g. rotate the page 90 degrees clockwise.
        page.rotation = .clockwise90
        
        // ... or set the polygon.
        page.polygon = SBSDKPolygon()
        
        // ... or apply filters.
        page.filters = [filter1, filter2]
        
        // If you want to apply multiple changes to the page at once, use the apply(...) function.
        // This will result in faster performance than applying each change individually.
        try page.apply(rotation: .clockwise90, polygon: SBSDKPolygon(), filters: [filter1, filter2])
    }
}

#Preview {
    ScannedPageProcessingSwiftUIView()
}
// @EndTag("Processing Scanned Page")
