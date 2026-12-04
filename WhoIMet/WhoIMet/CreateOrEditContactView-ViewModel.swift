//
//  CreateOrEditContactView-ViewModel.swift
//  WhoIMet
//
//  Created by Kelsey Steven on 12/3/26.
//

import Foundation
import SwiftUI
import SwiftData
import PhotosUI


extension CreateOrEditContactView {
    @Observable
    class ViewModel {
        var router: Router
        var locationManager = LocationManager()
        
        var selectedItem: PhotosPickerItem?
        var selectedImage: Image? = nil
        var name: String = ""
        var notes: String = ""
        var photo: Data?
        var onSave: (Contact) -> Void
        var contact: Contact?
        
        var showMapView: Bool {
            if let contact, let _ = contact.location {
                return true
            }
            
            if let location = locationManager.location {
                return true
            }
            
            return false
        }
        
        var mapCoords: CLLocationCoordinate2D? {
            if let contact, let location = contact.location {
                return try! locationManager.convertDataToLocation(location)?.coordinate
            }
            
            if contact == nil, let location = locationManager.location {
                return location.coordinate
            }
            
            return nil
        }

        
        
        init(contact: Contact? = nil, router: Router, onSave: @escaping (Contact) -> Void) {
            self.router = router
            self.onSave = onSave
            self.contact = contact
            self.selectedItem = nil
            
            if let contact {
                self.name = contact.name
                self.notes = contact.notes
                self.photo = contact.photo
                
                if let uiImage = UIImage(data: contact.photo) {
                    self.selectedImage = Image(uiImage: uiImage)
                }
            }
        }
        
        func loadSelectedImage() async {
            if let imageData = try? await selectedItem?.loadTransferable(type: Data.self) {
                photo = imageData
                
                let uiImage = UIImage(data: imageData)!
                selectedImage = Image(uiImage: uiImage)
            }
        }
        
        func saveContact() {
            guard let photo else { return }
            
            let toSave: Contact
            
            if let contact {
                // Update existing contact
                toSave = contact
                toSave.name = name
                toSave.notes = notes
                toSave.photo = photo
                
            } else {
                // Save new contact
                toSave = Contact(name: name,
                                 notes: notes,
                                 location: locationManager.locationData,
                                 photo: photo)
            }
            
            onSave(toSave)
            router.pop()
        }
    }
}
