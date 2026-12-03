//
//  ContactRow.swift
//  WhoIMet
//
//  Created by Kelsey Steven on 11/30/26.
//

import SwiftUI
import SwiftData


struct ContactRow: View {
    var contact: Contact
    
    var contactImage: Image {
        if let dataImage = UIImage(data: contact.photo) {
            return Image(uiImage: dataImage)
        }
        
        return Image(systemName: "photo.badge.exclamationmark")
    }
    
    
    var body: some View {
        NavigationLink(value: Route.itemDetail(contact)) {
            HStack {
                contactImage
                    .resizable()
                    .scaledToFit()
                    .clipShape(.circle)
                    .frame(width: 80, height: 80)
                
                Spacer()

                Text(contact.name)
                    .font(.headline)
                
                Spacer()
                Spacer()

            }
        }
    }
}


#Preview(traits: .modifier(ExampleData())) {
    @Previewable @Query var contacts: [Contact]
    ContactRow(contact: contacts.first!)
}
