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
                        CreateOrEditContact(contact: nil) { contact in
                            viewModel.add(contact: contact)
                        }
                    case .itemDetail(let contact):
                        CreateOrEditContact(contact: contact) { updatedContact in
                            viewModel.update(updatedContact)
                        }
                    }
                }
        }
        .environment(router)
    }
}
