//
//  ContentView.swift
//  BucketList
//
//  Created by Kelsey Steven on 11/25/26.
//

import MapKit
import SwiftUI


struct ContentView: View {
    @State private var viewModel = ViewModel()
    
    let startPosition = MapCameraPosition.region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: ViewModel.startLat,
                                           longitude: ViewModel.startLon),
            span: MKCoordinateSpan(latitudeDelta: 10, longitudeDelta: 10)
            )
        )
    
    
    var body: some View {
        VStack {
            if viewModel.isUnlocked {
                MapReader { proxy in
                    Map(initialPosition: startPosition) {
                        ForEach(viewModel.locations) { location in
                            Annotation(location.name, coordinate: location.coordinate) {
                                LocationBadgeView()
                                    .onLongPressGesture {
                                        viewModel.selectedPlace = location
                                    }
                            }
                        }
                    }
                        .onTapGesture { position in
                            addLocation(proxy: proxy, location: position)
                        }
                        .sheet(item: $viewModel.selectedPlace) { place in
                            LocationEditView(location: place) {
                                viewModel.updateLocation(to: $0)
                            }
                        }
                }
            } else { // Locations are locked
                Button("Unlock Places", action: viewModel.authenticate)
                    .padding()
                    .background(.blue)
                    .foregroundStyle(.white)
                    .clipShape(.capsule)
            }
        }
        .alert("Error", isPresented: $viewModel.showingError) {
            Button("Okay", role: .close) { }
        } message: {
            Text(viewModel.errorMessage)
        }
    }
    
    func addLocation(proxy: MapProxy, location: CGPoint) {
        if let coordinate = proxy.convert(location, from: .local) {
            viewModel.addLocation(at: coordinate)
        }
    }
}

#Preview {
    ContentView()
}
