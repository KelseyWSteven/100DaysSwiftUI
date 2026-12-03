//
//  WhoIMetApp.swift
//  WhoIMet
//
//  Created by Kelsey Steven on 11/30/26.
//

import SwiftUI
import SwiftData


@main
struct WhoIMetApp: App {
    let container: ModelContainer
    
    init() {
        container = try! ModelContainer(for: Contact.self)
    }
    
    var body: some Scene {
        WindowGroup {
            RootView()
                .modelContainer(container)
        }
    }
}


struct RootView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var router = Router()
    
    var body: some View {
        let repo = ContactRepository(context: modelContext)
        let viewModel = ContentView.ViewModel(repository: repo)
        
        NavigationStack(path: $router.path) {
            ContentView(viewModel: viewModel)
                .navigationDestination(for: Route.self) { route in
                    switch route {
                    case .createItem:
                        let addViewModel = CreateOrEditContactView.ViewModel(router: router) { contact in
                            viewModel.add(contact: contact)
                        }
                        CreateOrEditContactView(viewModel: addViewModel)
                    case .itemDetail(let contact):
                        let updateViewModel = CreateOrEditContactView.ViewModel(contact: contact,
                                                                          router: router) { updatedContact in
                            viewModel.update(updatedContact)
                        }
                        CreateOrEditContactView(viewModel: updateViewModel)
                    }
                }
        }
        .environment(router)
    }
}
