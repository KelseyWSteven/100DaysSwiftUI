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
    
    var body: some View {
        let repo = ContactRepository(context: modelContext)
        let viewModel = ContentView.ViewModel(repository: repo)
        ContentView(viewModel: viewModel)
    }
}
