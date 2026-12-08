//
//  MeView-ViewModel.swift
//  HotProspects
//
//  Created by Kelsey Steven on 12/7/26.
//

import Foundation
import SwiftUI


extension MeView {
    @Observable
    final class ViewModel {
        let context = CIContext()
        let filter = CIFilter.qrCodeGenerator()
        var qrCode = UIImage()

        var name: String {
            get {
                access(keyPath: \.name)
                return UserDefaults.standard.string(forKey: "name") ?? "Anonymous"
            }
            set {
                withMutation(keyPath: \.name) {
                    UserDefaults.standard.set(newValue, forKey: "name")
                }
            }
        }
        
        var emailAddress: String {
            get {
                access(keyPath: \.emailAddress)
                return UserDefaults.standard.string(forKey: "emailAddress") ?? "yourEmail@email.com"
            }
            set {
                withMutation(keyPath: \.emailAddress) {
                    UserDefaults.standard.set(newValue, forKey: "emailAddress")
                }
            }
        }
        
        
        func updateCode() {
            qrCode = generateQRCode(from: "\(name)\n\(emailAddress)")
        }
        
        func generateQRCode(from string: String) -> UIImage {
            filter.message = Data(string.utf8)
            
            if let outputImage = filter.outputImage {
                if let cgImage = context.createCGImage(outputImage, from: outputImage.extent) {
                    return UIImage(cgImage: cgImage)
                }
            }
            
            return UIImage(systemName: "xmark.circle") ?? UIImage()
        }
    }
}
