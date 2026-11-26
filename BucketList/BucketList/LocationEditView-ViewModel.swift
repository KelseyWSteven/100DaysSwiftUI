//
//  LocationEditView-ViewModel.swift
//  BucketList
//
//  Created by Kelsey Steven on 11/25/26.
//

import Foundation


enum LoadingState {
    case loading, loaded, failed
}


extension LocationEditView {
    @Observable
    class ViewModel {
        var name: String
        var description: String
        
        var loadingState = LoadingState.loading
        var pages = [Page]()
        
        var location: Location
        var onSave: (Location) -> Void
        
        
        init(location: Location,  onSave: @escaping (Location) -> Void) {
            self.name = location.name
            self.description = location.description
            self.loadingState = .loading
            self.location = location
            self.onSave = onSave
        }
        
        func fetchNearbyPlaces() async {
            let urlString = "https://en.wikipedia.org/w/api.php?ggscoord=\(location.latitude)%7C\(location.longitude)&action=query&prop=coordinates%7Cpageimages%7Cpageterms&colimit=50&piprop=thumbnail&pithumbsize=500&pilimit=50&wbptterms=description&generator=geosearch&ggsradius=10000&ggslimit=50&format=json"
            
            guard let url = URL(string: urlString) else {
                print("Bad URL: \(urlString)")
                return
            }
            
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                let items = try JSONDecoder().decode(Result.self, from: data)
                pages = items.query.pages.values.sorted()
                loadingState = .loaded
            } catch {
                loadingState = .failed
            }
        }
        
        func updateLocation() {
            var newLocation = location
            newLocation.id = UUID()
            newLocation.name = name
            newLocation.description = description
            
            onSave(newLocation)
        }
    }
}
