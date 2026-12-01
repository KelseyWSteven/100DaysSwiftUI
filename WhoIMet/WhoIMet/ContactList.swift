//
//  ContactList.swift
//  WhoIMet
//
//  Created by Kelsey Steven on 11/30/26.
//

import SwiftUI
import SwiftData


struct ContactList: View {
    @Bindable var viewModel: ContentView.ViewModel
    
    var body: some View {
        List {
            ForEach(viewModel.contacts) { contact in
                ContactRow(contact: contact)
            }
            .onDelete { indexSet in
                viewModel.delete(at: indexSet)
            }
        }
    }
}


#Preview(traits: .modifier(ExampleData())) {
    @Previewable @Environment(\.modelContext) var modelContext
    let repo = ContactRepository(context: modelContext)
    let viewModel = ContentView.ViewModel(repository: repo)
    
    ContactList(viewModel: viewModel)
}
