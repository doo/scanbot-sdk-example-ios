//
//  MRZAccessibilitySnippets.swift
//  ScanbotSDK Examples
//

import Foundation
import ScanbotSDK

func mrzZoomFlashlightAccessibilityLabels() -> SBSDKUI2MRZScannerScreenConfiguration {
    // @Tag("Camera screen: zoom and flashlight labels")
    let configuration = SBSDKUI2MRZScannerScreenConfiguration()

    // Show a text label below the zoom and flashlight buttons.
    configuration.actionBar.zoomButton.title.visible = true
    configuration.actionBar.torchButton.title.visible = true
    // @EndTag("Camera screen: zoom and flashlight labels")
    return configuration
}
