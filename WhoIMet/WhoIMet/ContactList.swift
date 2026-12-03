//
//  ContactList.swift
//  WhoIMet
//
//  Created by Kelsey Steven on 11/30/26.
//

import SwiftUI
import SwiftData


struct ContactList: View {
    @Environment(Router.self) private var router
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
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Add Contact", systemImage: "plus") {
                    router.push(Route.createItem)
                }
            }
            
            if viewModel.hasContacts {
                ToolbarItem(placement: .topBarLeading) {
                    EditButton()
                }
            }
        }
    }
}


#Preview(traits: .modifier(ExampleData())) {
    @Previewable @Environment(\.modelContext) var modelContext
    @Previewable @State var router = Router()

    let repo = ContactRepository(context: modelContext)
    let viewModel = ContentView.ViewModel(repository: repo)
    
    NavigationStack {
        ContactList(viewModel: viewModel)
            .onAppear {
                viewModel.loadContacts()
            }
    }
    .environment(router)
}
