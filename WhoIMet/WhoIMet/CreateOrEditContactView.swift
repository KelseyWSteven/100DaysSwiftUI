//
//  CreateOrEditContact.swift
//  WhoIMet
//
//  Created by Kelsey Steven on 11/30/26.
//

import SwiftUI
import SwiftData
import PhotosUI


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
        .navigationTitle(viewModel.contact?.name ?? "New Contact")
        .toolbar {
            Button("Save Contact", action: viewModel.saveContact)
        }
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
