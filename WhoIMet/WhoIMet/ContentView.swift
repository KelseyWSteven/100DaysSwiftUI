//
//  ContentView.swift
//  WhoIMet
//
//  Created by Kelsey Steven on 11/30/26.
//

import SwiftUI
import SwiftData


enum Route: Hashable {
    case createItem
    case itemDetail(Contact)
}


struct ContentView: View {
    @State private var viewModel: ContentView.ViewModel
    @State private var navPath = NavigationPath()
    
    
    init(viewModel: ContentView.ViewModel) {
        _viewModel = State(initialValue: viewModel)
    }
    
    
    var body: some View {
        NavigationStack(path: $navPath) {
            VStack {
                switch viewModel.loadingState {
                case .loading:
                    VStack {
                        ProgressView {
                            Text("Loading...")
                        }
                    }
                case .success:
                    if viewModel.hasContacts {
                        ContactList(viewModel: viewModel)
                    } else {
                        EmptyContactsView()
                    }
                case.failed:
                    Text("Contacts failed to load, try again later")
                }
            }
            .navigationTitle("Who I Met")
            .onAppear {
                viewModel.loadContacts()
            }
            .navigationDestination(for: Route.self) { route in
                switch route {
                case .createItem:
                    CreateOrEditContact(contact: nil, navPath: $navPath) { contact in
                        viewModel.add(contact: contact)
                    }
                case .itemDetail(let contact):
                    CreateOrEditContact(contact: contact, navPath: $navPath) { updatedContact in
                        viewModel.update(updatedContact)
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Add Contact", systemImage: "plus") {
                        navPath.append(Route.createItem)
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
}

#Preview(traits: .modifier(ExampleData())) {
    @Previewable @Environment(\.modelContext) var modelContext
    let repo = ContactRepository(context: modelContext)
    let viewModel = ContentView.ViewModel(repository: repo)
    ContentView(viewModel: viewModel)
}
