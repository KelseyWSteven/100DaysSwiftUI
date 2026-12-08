//
//  ContentView.swift
//  HotProspects
//
//  Created by Kelsey Steven on 12/4/26.
//

import SwiftUI
import SwiftData


struct ContentView: View {
    @Environment(\.modelContext) private var modelContext

    var body: some View {
        let repo = ProspectRepository(context: modelContext)

        TabView {
            let allVM = ProspectsView.ViewModel(repository: repo,
                                                filter: .everyone)
            ProspectsView(viewModel: allVM)
                .tabItem {
                    Label("Everyone", systemImage: "person.3")
                }
            
            let contactedVM = ProspectsView.ViewModel(repository: repo,
                                                      filter: .contacted)
            ProspectsView(viewModel: contactedVM)
                .tabItem {
                    Label("Contacted", systemImage: "checkmark.circle")
                }
            
            let uncontactedVM = ProspectsView.ViewModel(repository: repo,
                                                      filter: .uncontacted)
            ProspectsView(viewModel: uncontactedVM)
                .tabItem {
                    Label("Uncontacted", systemImage: "questionmark.diamond")
                }
            
            MeView()
                .tabItem {
                    Label("Me", systemImage: "person.crop.square")
                }
        }
    }
}

#Preview(traits: .modifier(ExampleData())) {
    ContentView()
}
