//
//  TIFFCreation.swift
//  ScanbotSDK Examples
//
//  Created by Danil Voitenko on 26.10.21.
//

import Foundation
import ScanbotSDK

// @Tag("Creating a TIFF from an SBSDKScannedDocument")
func createTIFF(from scannedDocument: SBSDKScannedDocument) {
    
    // The `SBSDKTIFFGenerator` has parameters where you can define various options,
    // e.g. compression algorithm or whether the document should be binarized.
    let parameters = SBSDKTIFFGeneratorParameters()
    
    do {
        // Create the TIFF generator using created parameters, do not encrypt the generated TIFF files.
        let generator = try SBSDKTIFFGenerator(parameters: parameters, useEncryptionIfAvailable: false)
        
        // Synchronously converts the scanned document to a multipage-TIFF file and saves it to the specified URL.
        // If output URL is `nil` the default TIFF location of the scanned document will be used.
        try generator.generate(from: scannedDocument)
    }
    catch {
        print("Error generating TIFF: \(error.localizedDescription)")
    }
}
// @EndTag("Creating a TIFF from an SBSDKScannedDocument")

// @Tag("Creating a TIFF from an image")
func createTIFF(from images: [UIImage]) {
    
    // Specify the file URL where the TIFF will be saved to.
    guard let outputTIFFURL = URL(string: "outputTIFF") else { return }

    // In case you want to encrypt your TIFF file, create a crypting provider, using a key provider and an encryption mode.
    let cryptingProvider = SBSDKCryptingProvider(block: {

        // Create a key provider that derives the encryption key from a password and a salt.
        let keyGenerator = SBSDKPBKDF2KeyGenerator(password: "password_example#42", salt: "salt_example#42", iterations: 10000)
        let keyProvider = SBSDKVolatileKeyProvider(keyGenerator: keyGenerator)

        // Create and return the AES-GCM encrypter with an encryption mode and the key provider.
        // Make sure, you always create a new instance of the encrypter in this block.
        return SBSDKAESGCMEncrypter(mode: .AES256, keyProvider: keyProvider, authenticationTag: nil)
    })
    
    // Set the created crypting provider as the default one for Scanbot SDK.
    // Important: If you set a default crypting provider, all other Scanbot SDK components will also use this encrypter, including all stored images.
    Scanbot.defaultCryptingProvider = cryptingProvider

    // The `SBSDKTIFFGenerator` has parameters where you can define various options,
    // e.g. compression algorithm or whether the document should be binarized.
    let parameters = SBSDKTIFFGeneratorParameters()
    
    do {
        // Create the TIFF generator using created parameters, enable encryption of the generated TIFF files.
        let tiffImageGenerator = try SBSDKTIFFGenerator(parameters: parameters, useEncryptionIfAvailable: true)
        
        // Create ImageRefs from UIImages.
        let imageRefs: [SBSDKImageRef] = images.map { uiImage in
            SBSDKImageRef.fromUIImage(image: uiImage)
        }
        
        // Asynchronously generate a multipage-TIFF file from the given images and save it to the specified URL.
        // The completion handler passes a file URL where the file was saved, or nil if the operation did not succeed.
        tiffImageGenerator.generate(from: imageRefs, to: outputTIFFURL, completion: { url, error in
            
            if let url = url {
                // Handle the URL.
                
            } else if let error {
                // Handle the error.
            }
        })
    }
    catch {
        print("Error generating TIFF: \(error.localizedDescription)")
    }
}
// @EndTag("Creating a TIFF from an image")
