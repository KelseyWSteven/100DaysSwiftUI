//
//  ContentView.swift
//  WhoIMet
//
//  Created by Kelsey Steven on 11/30/26.
//

import SwiftUI
import SwiftData


struct ContentView: View {
    @State private var viewModel: ContentView.ViewModel
    
    
    init(viewModel: ContentView.ViewModel) {
        _viewModel = State(initialValue: viewModel)
    }
    
    
    var body: some View {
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
    }
}

#Preview(traits: .modifier(ExampleData())) {
    @Previewable @Environment(\.modelContext) var modelContext
    @Previewable @State var router = Router()

    let repo = ContactRepository(context: modelContext)
    let viewModel = ContentView.ViewModel(repository: repo)
    
    NavigationStack(path: $router.path) {
            ContentView(viewModel: viewModel)
    }
    .environment(router)
}
