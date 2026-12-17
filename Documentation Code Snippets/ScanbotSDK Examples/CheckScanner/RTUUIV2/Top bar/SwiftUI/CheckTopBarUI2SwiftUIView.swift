//
//  CheckTopBarUI2SwiftUIView.swift
//  ScanbotSDK Examples
//

import SwiftUI
// @Tag("Top bar")
import ScanbotSDK

struct CheckTopBarUI2SwiftUIView: View {
    
    @State private var configuration: SBSDKUI2CheckScannerScreenConfiguration = {
        
        // Create the default configuration object.
        let configuration = SBSDKUI2CheckScannerScreenConfiguration()

        // Set the top bar mode.
        configuration.topBar.mode = .gradient

        // Set the background color which will be used as a gradient.
        configuration.topBar.backgroundColor = SBSDKUI2Color(colorString: "#C8193C")

        // Set the status bar mode.
        configuration.topBar.statusBarMode = .light

        // Configure the cancel button.
        configuration.topBar.cancelButton.text = "Cancel"
        configuration.topBar.cancelButton.foreground.color = SBSDKUI2Color(colorString: "#FFFFFF")

        
        return configuration
    }()
    
    @State private var result: SBSDKUI2CheckScannerUIResult?
    @State private var scanError: Error?
    
    var body: some View {
        
        if result == nil && scanError == nil {
            
            // Create and present the scanner view.
            SBSDKUI2CheckScannerView(configuration: configuration, completion: { result, error in
                
                if let result {

                    // Handle the result.

                    // Cast the resulting generic document to the appropriate check model using the `wrap` method.
                    if let genericDocument = result.check, let wrapper = genericDocument.wrap() {
                        // Select the appropriate check type based on the wrapper instance
                        if let usaCheck = wrapper as? SBSDKCheckDocumentModelUSACheck {
                            // Retrieve values from the USA Check
                            if let accountNumber = usaCheck.accountNumber?.value {
                                print("Account number: \(accountNumber.text), Confidence: \(accountNumber.confidence)")
                            }
                            if let transitNumber = usaCheck.transitNumber?.value {
                                print("Transit number: \(transitNumber.text), Confidence: \(transitNumber.confidence)")
                            }
                            if let auxiliaryOnUs = usaCheck.auxiliaryOnUs?.value {
                                print("Auxiliary On-Us: \(auxiliaryOnUs.text), Confidence: \(auxiliaryOnUs.confidence)")
                            }
                        } else if let unknownCheck = wrapper as? SBSDKCheckDocumentModelUnknownCheck {
                            // Handle unknown check format
                            print("Unknown check format detected")
                            // Access available fields from the unknown check format
                            if let fields = genericDocument.allFields(includeEmptyFields: false) {
                                for field in fields {
                                    if let value = field.value {
                                        print("\(field.type.name): \(value.text), Confidence: \(value.confidence)")
                                    }
                                }
                            }
                            // Other check types can be added as needed (AUS, FRA, IND, ISR, KWT, etc.)
                        }
                    }
                            
                }
                
                self.result = result
                self.scanError = error
            })
                    .ignoresSafeArea()

            
        } else if let scanError {
            
            switch scanError {
            case SBSDKError.operationCanceled:
                Text("The operation was cancelled before completion or by the user")
            default:
                // Any other error
                Text("Error scanning check: \(scanError.localizedDescription)")
            }
            
        } else {
            EmptyView()
        }
    }
}

#Preview {
    CheckTopBarUI2SwiftUIView()
}
// @EndTag("Top bar")
