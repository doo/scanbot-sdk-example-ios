//
//  TextPatternAccessibilitySnippets.swift
//  ScanbotSDK Examples
//

import Foundation
import ScanbotSDK

func textPatternZoomFlashlightAccessibilityLabels() -> SBSDKUI2TextPatternScannerScreenConfiguration {
    // @Tag("Camera screen: zoom and flashlight labels")
    let configuration = SBSDKUI2TextPatternScannerScreenConfiguration()

    // Show a text label below the zoom and flashlight buttons.
    configuration.actionBar.zoomButton.title.visible = true
    configuration.actionBar.torchButton.title.visible = true
    // @EndTag("Camera screen: zoom and flashlight labels")
    return configuration
}
