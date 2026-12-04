//
//  CreateOrEditContact.swift
//  WhoIMet
//
//  Created by Kelsey Steven on 11/30/26.
//

import SwiftUI
import SwiftData
import PhotosUI
import MapKit


struct CreateOrEditContactView: View {
    @Environment(Router.self) private var router
    @State private var viewModel: CreateOrEditContactView.ViewModel
    
    
    init(viewModel: CreateOrEditContactView.ViewModel) {
        _viewModel = State(initialValue: viewModel)
    }
    
    
    var body: some View {
        VStack {
            Form {
                TextField("Name", text: $viewModel.name)
                
                Section {
                    Text("Notes")
                    TextEditor(text: $viewModel.notes)
                        .frame(minHeight: 120)
                }
                
                Section {
                    Text("Contact image")
                    PhotosPicker(selection: $viewModel.selectedItem, matching: .images) {
                        if let selected = viewModel.selectedImage {
                            selected
                                .resizable()
                                .scaledToFit()
                                .frame(width: 250, height: 250)
                        } else {
                            ContentUnavailableView("No Picture",
                                                   systemImage: "photo.badge.plus",
                                                   description: Text("Tap to import a photo"))
                        }
                    }
                    .onChange(of: viewModel.selectedItem) {
                        Task {
                            await viewModel.loadSelectedImage()
                        }
                    }
                }
            }
            
            if viewModel.showMapView {
                let coords = viewModel.mapCoords! // Force unwrapped since they must exist if showMapView is true
                let startPosition = MapCameraPosition.region(
                    MKCoordinateRegion(
                        center: CLLocationCoordinate2D(latitude: coords.latitude,
                                                       longitude: coords.longitude),
                        span: MKCoordinateSpan(latitudeDelta: 2, longitudeDelta: 2)
                        )
                    )
                Map(initialPosition: startPosition) {
                    Annotation("Meeting Spot", coordinate: viewModel.mapCoords!) {
                        LocationBadgeView()
                    }
                }
            } else {
                Text("Location not available")
            }
        }
        .navigationTitle(viewModel.contact?.name ?? "New Contact")
        .toolbar {
            Button("Save Contact", action: viewModel.saveContact)
        }
        .onAppear(perform: viewModel.locationManager.start)
    }
}


#Preview(traits: .modifier(ExampleData())) {
    @Previewable @Query var contacts: [Contact]
    @Previewable @State var router = Router()

    NavigationStack {
        // Show UI without a loaded contact
//        let viewModel = CreateOrEditContactView.ViewModel(router: router,
//                                                          onSave: {contact in })
//        CreateOrEditContactView(viewModel: viewModel)
        
        let viewModel = CreateOrEditContactView.ViewModel(contact: contacts.first!,
                                                          router: router,
                                                          onSave: {contact in })
        CreateOrEditContactView(viewModel: viewModel)
    }
    .environment(router)
}
