//
//  LocationEditView.swift
//  BucketList
//
//  Created by Kelsey Steven on 11/25/26.
//

import SwiftUI


struct LocationEditView: View {
    @Environment(\.dismiss) var dismiss
    
    @State private var viewModel: LocationEditView.ViewModel
    
    
    init(location: Location,  onSave: @escaping (Location) -> Void) {
        self.viewModel = ViewModel(location: location, onSave: onSave)
    }
    
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Name", text: $viewModel.name)
                    TextField("Description", text: $viewModel.description)
                }
                
                Section {
                    switch viewModel.loadingState {
                    case .loading:
                        Text("Loading...")
                    case .loaded:
                        ForEach(viewModel.pages) { page in
                            Text("\(Text(page.title).font(.headline)) : \(Text(page.description).italic())")
                        }
                    case .failed:
                        Text("Loading failed, try again later")
                    }
                }
            }
            .navigationTitle("Edit Location")
            .toolbar {
                Button("Save") {
                    viewModel.updateLocation()
                    dismiss()
                }
            }
            .task {
                await viewModel.fetchNearbyPlaces()
            }
        }
    }
}

#Preview {
    LocationEditView(location: .example) { _ in }
}
