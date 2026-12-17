//
//  BarcodeAccessibilitySnippets.swift
//  ScanbotSDK Examples
//

import Foundation
import ScanbotSDK

func barcodeZoomFlashlightAccessibilityLabels() -> SBSDKUI2BarcodeScannerScreenConfiguration {
    // @Tag("Camera screen: zoom and flashlight labels")
    let configuration = SBSDKUI2BarcodeScannerScreenConfiguration()

    // Show a text label below the zoom and flashlight buttons.
    configuration.actionBar.zoomButton.title.visible = true
    configuration.actionBar.torchButton.title.visible = true
    // @EndTag("Camera screen: zoom and flashlight labels")
    return configuration
}

func barcodeArOverlayStrokeOutline() -> SBSDKUI2BarcodeScannerScreenConfiguration {
    // @Tag("AR overlay: polygon stroke outline")
    let configuration = SBSDKUI2BarcodeScannerScreenConfiguration()

    // Configure the usecase.
    let usecase = SBSDKUI2MultipleScanningMode()

    // Show the AR overlay.
    usecase.arOverlay.visible = true

    // Draw a thin outline around the overlay polygons instead of the default shadow.
    usecase.arOverlay.polygon.outlineMode = .stroke

    // Set the configured usecase.
    configuration.useCase = usecase
    // @EndTag("AR overlay: polygon stroke outline")
    return configuration
}
