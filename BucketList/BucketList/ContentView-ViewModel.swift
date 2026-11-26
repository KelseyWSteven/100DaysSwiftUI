//
//  ContentView-ViewModel.swift
//  BucketList
//
//  Created by Kelsey Steven on 11/25/26.
//

import Foundation
import CoreLocation
import LocalAuthentication


extension ContentView {
    @Observable
    class ViewModel {
        static let startLat: Double = 56
        static let startLon: Double = -3
        
        let savePath = URL.documentsDirectory.appending(path: "SavedPlaces")
        
        private(set) var locations: [Location]
        var selectedPlace: Location?
        var isUnlocked = false
        
        var errorMessage: String = ""
        var showingError = false
        
        
        init() {
            do {
                let data = try Data(contentsOf: savePath)
                locations = try JSONDecoder().decode([Location].self, from: data)
            } catch {
                locations = []
            }
        }
        
        func addLocation(at point: CLLocationCoordinate2D) {
            let newLocation = Location(id: UUID(),
                                       name: "New Location",
                                       description: "",
                                       latitude: point.latitude,
                                       longitude: point.longitude)
            locations.append(newLocation)
            
            save()
        }
        
        func updateLocation(to location: Location) {
            guard let selectedPlace else { return }
            
            if let index = locations.firstIndex(of: selectedPlace) {
                locations[index] = location
            }
            
            save()
        }
        
        func save() {
            do {
                let data = try JSONEncoder().encode(locations)
                try data.write(to: savePath, options: [.atomic, .completeFileProtection])
            } catch {
                errorMessage = "Unable to save locations."
                showingError = true
            }
        }
        
        func authenticate() {
            let context = LAContext()
            var error: NSError?
            
            if context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) {
                let reason = "Please authenticate to unlock your places"
                context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: reason) { success, authError in
                    
                    if success {
                        self.isUnlocked = true
                        
                    } else {
                        self.errorMessage = "Could not unlock"
                        self.showingError = true
                    }
                }
            } else {
                errorMessage = "No Biometrics, could not unlock"
                showingError = true
            }
        }
    }
}
