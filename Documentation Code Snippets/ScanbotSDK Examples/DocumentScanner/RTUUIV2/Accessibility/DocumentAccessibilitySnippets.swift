//
//  DocumentAccessibilitySnippets.swift
//  ScanbotSDK Examples
//

import Foundation
import ScanbotSDK

func cameraToolbarAccessibilityLabels() -> SBSDKUI2DocumentScanningFlow {
    // @Tag("Camera screen: toolbar labels")
    let configuration = SBSDKUI2DocumentScanningFlow()

    // Show a text label below each icon of the bottom toolbar.
    let toolbar = configuration.screens.camera.toolbar
    toolbar.importButton.title.visible = true
    toolbar.autoSnappingModeButton.title.visible = true
    toolbar.manualSnappingModeButton.title.visible = true
    toolbar.torchOnButton.title.visible = true
    toolbar.torchOffButton.title.visible = true
    // @EndTag("Camera screen: toolbar labels")
    return configuration
}

func cameraNonAnimatedShutterButton() -> SBSDKUI2DocumentScanningFlow {
    // @Tag("Camera screen: non-animated shutter button")
    let configuration = SBSDKUI2DocumentScanningFlow()

    // Keep the shutter button static, also while auto snapping is active.
    configuration.screens.camera.toolbar.shutterButton.mode = .nonAnimated
    // @EndTag("Camera screen: non-animated shutter button")
    return configuration
}

func reviewReorderAccessibilityControls() -> SBSDKUI2DocumentScanningFlow {
    // @Tag("Review screen: reorder accessibility controls")
    let configuration = SBSDKUI2DocumentScanningFlow()

    // Show the per-page menu with the move actions, as an alternative to drag and drop.
    configuration.screens.reorderPages.menu.visible = true
    // @EndTag("Review screen: reorder accessibility controls")
    return configuration
}

func reviewZoomAccessibilityControls() -> SBSDKUI2DocumentScanningFlow {
    // @Tag("Review screen: zoom accessibility controls")
    let configuration = SBSDKUI2DocumentScanningFlow()

    // Show the zoom and pan controls, as an alternative to pinch and drag gestures.
    configuration.screens.review.zoomOverlay.controlButton.visible = true
    // @EndTag("Review screen: zoom accessibility controls")
    return configuration
}

func croppingAccessibilityControls() -> SBSDKUI2DocumentScanningFlow {
    // @Tag("Cropping screen: accessibility controls")
    let configuration = SBSDKUI2DocumentScanningFlow()

    // Show the toolbar with the controls for moving the crop handles, as an alternative to dragging.
    configuration.screens.cropping.accessibilityToolbar.visible = true
    // @EndTag("Cropping screen: accessibility controls")
    return configuration
}

func cameraPolygonStrokeOutline() -> SBSDKUI2DocumentScanningFlow {
    // @Tag("Camera screen: polygon stroke outline")
    let configuration = SBSDKUI2DocumentScanningFlow()

    // Draw a thin outline around the document polygon instead of the default shadow.
    configuration.screens.camera.polygon.outlineMode = .stroke
    // @EndTag("Camera screen: polygon stroke outline")
    return configuration
}

func croppingPolygonStrokeOutline() -> SBSDKUI2DocumentScanningFlow {
    // @Tag("Cropping screen: polygon stroke outline")
    let configuration = SBSDKUI2DocumentScanningFlow()

    // Draw a thin outline around the crop polygon lines and handles instead of the default shadow.
    configuration.screens.cropping.croppingPolygonOutlineMode = .stroke
    // @EndTag("Cropping screen: polygon stroke outline")
    return configuration
}
