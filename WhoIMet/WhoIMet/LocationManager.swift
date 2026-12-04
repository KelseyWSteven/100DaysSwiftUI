//
//  LocationManager.swift
//  WhoIMet
//
//  Created by Kelsey Steven on 12/3/26.
//

import CoreLocation


@Observable
final class LocationManager: NSObject, CLLocationManagerDelegate {
    private let manager = CLLocationManager()
    var authorizationStatus: CLAuthorizationStatus = .notDetermined
    var location: CLLocation?
    
    var locationData: Data? {
        guard let location else { return nil }
        
        do {
            return try NSKeyedArchiver.archivedData(withRootObject: location,
                                                    requiringSecureCoding: true)
        } catch {
            print("Could not convert location into Data for storage")
            return nil
        }
    }
    
    
    override init() {
        super.init()
        manager.delegate = self
        self.authorizationStatus = manager.authorizationStatus
    }
    
    
    func convertDataToLocation(_ data: Data)  throws -> CLLocation? {
        try NSKeyedUnarchiver.unarchivedObject(
            ofClass: CLLocation.self,
            from: data
        )
    }
    
    func start() {
        manager.requestWhenInUseAuthorization()
        manager.startUpdatingLocation()
    }
    
    func locationManager(_ manager: CLLocationManager,
                         didUpdateLocations locations: [CLLocation]) {
        guard let lastLocation = locations.last else { return }
        location = lastLocation
    }
    
    // Automatically called when the manager initializes or when permissions change
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        self.authorizationStatus = manager.authorizationStatus
    }
}
