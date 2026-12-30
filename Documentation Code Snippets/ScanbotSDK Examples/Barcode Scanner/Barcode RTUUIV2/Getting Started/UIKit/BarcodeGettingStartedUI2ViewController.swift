//
//  BarcodeGettingStartedUI2ViewController.swift
//  ScanbotSDK Examples
//
//  Created by Rana Sohaib on 15.07.25.
//

import Foundation
import ScanbotSDK

class BarcodeGettingStartedUI2ViewController: UIViewController {
    
    func launchRTUUIv2Scanner() {
        
        // @Tag("Launching the scanner")
        // @Tag("Present Barcode Scanner")
        Task {
            // Create the default configuration object.
            let configuration = SBSDKUI2BarcodeScannerScreenConfiguration()
            
            // Present the view controller modally.
            do {
                let result = try await SBSDKUI2BarcodeScannerViewController.present(on: self,
                                                                                    configuration: configuration)
                // Process the result as needed.
                
            } catch SBSDKError.operationCanceled {
                print("The operation was cancelled before completion or by the user")
                
            } catch {
                // Any other error
                print("Error scanning barcode: \(error.localizedDescription)")
            }
        }
        // @EndTag("Present Barcode Scanner")
        // @EndTag("Launching the scanner")
    }
    
    func launchRTUUIv2Scanner(json: String) {
        Task {
            do {
                let report = try SBSDKJSONValidator.validate(
                    json: json,
                    configurationClass: SBSDKUI2BarcodeScannerScreenConfiguration.self)
                guard report.isValid else {
                    var message = report.issues.map { "\($0.path): \($0.message)" }
                        .joined(separator: "\n")
                    if !report.isComplete {
                        message += "\nFix the decoding error and validate again to check unknown fields."
                    }
                    let alert = UIAlertController(title: "Invalid JSON",
                                                  message: message,
                                                  preferredStyle: .alert)
                    alert.addAction(UIAlertAction(title: "OK", style: .default))
                    present(alert, animated: true)
                    return
                }
                let configuration = try JSONDecoder().decode(
                    SBSDKUI2BarcodeScannerScreenConfiguration.self, from: Data(json.utf8))
                _ = try await SBSDKUI2BarcodeScannerViewController.present(
                    on: self, configuration: configuration)
            } catch SBSDKError.operationCanceled {
                return
            } catch {
                let alert = UIAlertController(title: "Error creating the scanner",
                                              message: error.localizedDescription,
                                              preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "OK", style: .default))
                present(alert, animated: true)
            }
        }
    }

    // @Tag("Handling the result")
    func handleScanResults() {
        
        Task {
            // Create the default configuration object.
            let configuration = SBSDKUI2BarcodeScannerScreenConfiguration()
            
            // Present the view controller modally.
            do {
                let result = try await SBSDKUI2BarcodeScannerViewController.present(on: self,
                                                                                    configuration: configuration)
                // Process result
                result.items.forEach({ item in
                    
                    print("Barcode Identity String: \(item.barcode.identityString)")
                    print("Scan count: \(item.count)")
                    print("Barcode Text: \(item.barcode.text)")
                    print("Barcode Text with Extension: \(item.barcode.textWithExtension)")
                    print("Barcode Format: \(item.barcode.format)")
                    
                    // Retrieve the extracted (known) document.
                    // e.g Boarding Pass
                    if let boardingPass = SBSDKBarcodeDocumentModelBoardingPass(document: item.barcode.extractedDocument) {
                        
                        if let passengerName = boardingPass.passengerName {
                            print("Passenger name: \(passengerName)")
                        }
                        print("Number of legs: \(boardingPass.legs)")
                        
                        boardingPass.legs.forEach({ (leg) in
                            print("Flight number: \(leg.flightNumber?.value?.text ?? "")")
                            print("Seat number: \(leg.seatNumber?.value?.text ?? "")")
                            print("Date of flight julian: \(leg.dateOfFlightJulian?.value?.text ?? "")")
                            print("Departure Airport code: \(leg.departureAirportCode?.value?.text ?? "")")
                            print("Destination Airport code: \(leg.destinationAirportCode?.value?.text ?? "")")
                            
                            // or print all fields.
                            leg.document.fields.forEach({ field in
                                print("\n" + "\(field.type.displayText ?? ""): \(field.value?.text ?? "")")
                            })
                        })
                        
                        // or print all fields.
                        boardingPass.document.fields.forEach({ field in
                            print("\n" + "\(field.type.displayText ?? ""): \(field.value?.text ?? "")")
                        })
                    }
                })
            }
            catch SBSDKError.operationCanceled {
                print("The operation was cancelled before completion or by the user")
                
            } catch {
                // Any other error
                print("Error scanning barcode: \(error.localizedDescription)")
            }
        }
    }
    // @EndTag("Handling the result")
}
