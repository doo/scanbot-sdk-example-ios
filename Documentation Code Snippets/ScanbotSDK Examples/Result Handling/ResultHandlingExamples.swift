//
//  ResultHandlingExamples.swift
//  ScanbotSDK Examples
//
//  Created by Rana Sohaib on 19.11.25.
//

import UIKit
import ScanbotSDK

// @Tag("Example of handling errors")
func handleError(_ error: Error) {
    
    if (error as? SBSDKError)?.isCanceled == true {
        checkCanceledError(error)
        return
    }

    print("Error: \(error.localizedDescription)")
    
    // Cast `Error` to type `SBSDKError` to access underlying SDK properties.
    // We can safely assume that only `SBSDKErrors` are thrown.
    let sdkError = error as! SBSDKError

    // Use switch to determine the error and handle it according to your use case.
    switch sdkError {
    case .unknownError(let string): return
    case .invalidLicense(let string): return
    case .nullPointer(let string): return
    case .invalidArgument(let string): return
    case .invalidImageRef(let string): return
    case .componentUnavailable(let string):return
    case .illegalState(let string): return
    case .ioError(let string): return
    case .invalidData(let string): return
    case .operationCanceled(let string): return
    case .outOfMemory(let string): return
    case .timeout(let string): return
    default: print("Unknown error code with description: \(sdkError.localizedDescription)")
    }
}
// @EndTag("Example of handling errors")

// @Tag("Example of isCanceled property")
func checkCanceledError(_ error: Error) {
    
    // Check if the error represents a canceled operation.
    if let sdkError = error as? SBSDKError, sdkError.isCanceled {
        print("The operation was cancelled before completion or by the user: \(error.localizedDescription)")
    }
}
// @EndTag("Example of isCanceled property")

// MARK: Non-UI Components Result Handling

// Check
// @Tag("Check: handling results with do-catch")
func doCatchCheckExample() {
    
    // The image containing a check.
    guard let image = UIImage(named: "checkImage") else { return }

    do {
        // Create an instance of the scanner.
        let scanner = try SBSDKCheckScanner(configuration: .init())
        
        // Create an image ref from UIImage.
        let imageRef = SBSDKImageRef.fromUIImage(image: image)
        
        // Run scanner on the given image.
        let result = try scanner.run(image: imageRef)
    }
    catch {
        print("Error scanning check: \(error.localizedDescription)")
    }
}
// @EndTag("Check: handling results with do-catch")

// @Tag("Check: handling results with try?")
func optionalTryCheckExample() {
    
    // The image containing a check.
    guard let image = UIImage(named: "checkImage") else { return }
    
    // Create an instance of the scanner.
    let scanner = try? SBSDKCheckScanner(configuration: .init())
    
    // Create an image ref from UIImage.
    let imageRef = SBSDKImageRef.fromUIImage(image: image)
    
    // Run scanner on the given image.
    let result = try? scanner?.run(image: imageRef)
    
    if let result {
        
        // Handle the result.
        // e.g get the cropped image.
        let croppedImage = try? result.croppedImage?.toUIImage()
        
    } else {
        // Handle failure.
        // Note: Here you do not have any information about the error contrary to the `do-catch`
        // as the `error` itself is not available.
    }
}
// @EndTag("Check: handling results with try?")

// Document
// @Tag("Document: handling results with do-catch")
func doCatchDocumentExample() {
    
    // The image containing a document.
    guard let image = UIImage(named: "documentImage") else { return }

    do {
        // Create an instance of the scanner.
        let scanner = try SBSDKDocumentScanner(configuration: .init())
        
        // Create an image ref from UIImage.
        let imageRef = SBSDKImageRef.fromUIImage(image: image)
        
        // Run scanner on the given image.
        let result = try scanner.run(image: imageRef)
    }
    catch {
        print("Error scanning a document: \(error.localizedDescription)")
    }
}
// @EndTag("Document: handling results with do-catch")

// @Tag("Document: handling results with try?")
func optionalTryDocumentExample() {
    
    // The image containing a document.
    guard let image = UIImage(named: "documentImage") else { return }
    
    // Create an instance of the scanner.
    let scanner = try? SBSDKDocumentScanner(configuration: .init())
    
    // Create an image ref from UIImage.
    let imageRef = SBSDKImageRef.fromUIImage(image: image)
    
    // Run scanner on the given image.
    let result = try? scanner?.run(image: imageRef)
    
    if let result {
        // Handle the result.
        
    } else {
        // Handle failure.
        // Note: Here you do not have any information about the error contrary to the `do-catch`
        // as the `error` itself is not available.
    }
}
// @EndTag("Document: handling results with try?")

// MARK: UI Components Result Handling

// Check
// @Tag("Check: handling results in Ready-to-Use UI Component")
class CheckRTUUIResultHandlingExampleViewController: UIViewController {
    
    func startScanning() {
        
        // Present the view controller modally.
        do {
            try SBSDKUI2CheckScannerViewController.present(on: self,
                                                           configuration: .init()) { controller, result, error in
                if let error {
                    
                    // We can safely assume that only `SBSDKErrors` are thrown.
                    let sdkError = error as! SBSDKError
                    
                    // Check if the error represents a canceled operation.
                    if sdkError.isCanceled {
                        print("The operation was cancelled before completion or by the user")
                        
                    } else {
                        print("Error scanning check: \(sdkError.localizedDescription)")
                    }
                    
                } else if let result {
                    // Handle the result.
                }
            }
        } catch {
            // `present(...)` now throws on an invalid/missing license.
            print("Failed to present the check scanner: \(error.localizedDescription)")
        }
    }
}
// @EndTag("Check: handling results in Ready-to-Use UI Component")

// @Tag("Check: handling results in Custom UI Component")
class CheckClassicResultHandlingExampleViewController: UIViewController, SBSDKCheckScannerViewControllerDelegate {
    
    func checkScannerViewController(_ controller: SBSDKCheckScannerViewController,
                                    didScanCheck result: SBSDKCheckScanningResult,
                                    isHighRes: Bool) {
        // Handle the result.
    }
    
    func checkScannerViewController(_ controller: SBSDKCheckScannerViewController,
                                    didFailScanning error: any Error) {
        // Handle the error.
        
        // We can safely assume that only `SBSDKErrors` are thrown.
        let sdkError = error as! SBSDKError
        
        // Check if the error represents a canceled operation.
        if sdkError.isCanceled {
            print("The operation was cancelled before completion or by the user")
            
        } else {
            print("Error scanning check: \(sdkError.localizedDescription)")
        }
    }
}
// @EndTag("Check: handling results in Custom UI Component")

// Document
// @Tag("Document: handling results in Ready-to-Use UI Component")
class DocumentRTUUIResultHandlingExampleViewController: UIViewController {
    
    func startScanning() {
        
        // Present the view controller modally.
        do {
            let controller = try SBSDKUI2DocumentScannerController.present(on: self,
                                                                           configuration: .init())
            { controller, document, error in
                
                // Completion handler to process the result.
                
                if let document {
                    // Handle the document.
                    
                } else if let error {
                    
                    // We can safely assume that only `SBSDKErrors` are thrown.
                    let sdkError = error as! SBSDKError
                    
                    // Check if the error represents a canceled operation.
                    if sdkError.isCanceled {
                        print("The operation was cancelled before completion or by the user")
                        
                    } else {
                        print("Error scanning document: \(sdkError.localizedDescription)")
                    }
                }
            }
        }
        catch {
            print("Error while presenting the document scanner: \(error.localizedDescription)")
        }
    }
}
// @EndTag("Document: handling results in Ready-to-Use UI Component")

// @Tag("Document: handling results in Custom UI Component")
class DocumentClassicResultHandlingExampleViewController: UIViewController, SBSDKDocumentScannerViewControllerDelegate {
    
    func documentScannerViewController(_ controller: SBSDKDocumentScannerViewController,
                                       didSnapDocumentImage documentImage: SBSDKImageRef,
                                       on originalImage: SBSDKImageRef,
                                       with result: SBSDKDocumentDetectionResult?,
                                       autoSnapped: Bool) {
        // Handle the result.
    }
    
    func documentScannerViewController(_ controller: SBSDKDocumentScannerViewController,
                                       didFailScanning error: any Error) {
        // Handle the error.
        
        // We can safely assume that only `SBSDKErrors` are thrown.
        let sdkError = error as! SBSDKError
        
        // Check if the error represents a canceled operation.
        if sdkError.isCanceled {
            print("The operation was cancelled before completion or by the user")
            
        } else {
            print("Error scanning document: \(sdkError.localizedDescription)")
        }
    }
}
// @EndTag("Document: handling results in Custom UI Component")
