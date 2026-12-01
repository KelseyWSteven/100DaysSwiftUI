//
//  CreateOrEditContact.swift
//  WhoIMet
//
//  Created by Kelsey Steven on 11/30/26.
//

import SwiftUI
import SwiftData
import PhotosUI


struct CreateOrEditContact: View {
    @Binding var navPath: NavigationPath
    
    @State private var selectedItem: PhotosPickerItem?
    @State private var selectedImage: Image?
    @State private var name: String = ""
    @State private var notes: String = ""
    @State private var photo: Data?
    
    var onSave: (Contact) -> Void
    var contact: Contact?

    
    init(contact: Contact? = nil, navPath: Binding<NavigationPath>, onSave: @escaping (Contact) -> Void) {
        self._navPath = navPath
        self.onSave = onSave
        self.contact = contact

        if let contact {
            _name = State(initialValue: contact.name)
            _notes = State(initialValue: contact.notes)
            _photo = State(initialValue: contact.photo)
            
            let uiImage = UIImage(data: self.photo!)!
            _selectedImage = State(initialValue: Image(uiImage: uiImage))
        }
    }
    
    
    var body: some View {
        VStack {
            Form {
                TextField("Name", text: $name)
                
                Section {
                    Text("Notes")
                    TextEditor(text: $notes)
                        .frame(minHeight: 120)
                }
                
                PhotosPicker(selection: $selectedItem, matching: .images) {
                    if let selectedImage {
                        selectedImage
                            .resizable()
                            .scaledToFit()
                            .frame(width: 250, height: 250)
                    } else {
                        ContentUnavailableView("No Picture",
                                               systemImage: "photo.badge.plus",
                                               description: Text("Tap to import a photo"))
                    }
                }
                .onChange(of: selectedItem) {
                    Task {
                        if let imageData = try? await selectedItem?.loadTransferable(type: Data.self) {
                            photo = imageData
                            
                            let uiImage = UIImage(data: imageData)!
                            selectedImage = Image(uiImage: uiImage)
                        }
                    }
                }
            }
        }
        .navigationTitle(contact?.name ?? "New Contact")
        .toolbar {
            Button("Save Contact") {
                guard let photo else { return }
                
                let toSave: Contact
                
                if let contact {
                    toSave = contact
                    toSave.name = name
                    toSave.notes = notes
                    toSave.photo = photo
                } else {
                    toSave = Contact(name: name,
                                     notes: notes,
                                     photo: photo)
                }
                
                onSave(toSave)
                navPath.removeLast()
            }
        }
    }
}


#Preview(traits: .modifier(ExampleData())) {
    @Previewable @Query var contacts: [Contact]
    @Previewable @State var navPath = NavigationPath()
    
    NavigationStack {
        CreateOrEditContact(contact: contacts.first!,
                            navPath: $navPath,
                            onSave: {contact in })
    }

//    CreateOrEditContact() // show UI without a loaded contact
}
