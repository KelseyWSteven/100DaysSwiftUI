//
//  ContentView.swift
//  HotProspects
//
//  Created by Kelsey Steven on 12/4/26.
//

import SwiftUI
import SwiftData


struct ContentView: View {
    var body: some View {
        TabView {
            ProspectsRootView(filter: .everyone)
                .tabItem {
                    Label("Everyone", systemImage: "person.3")
                }
            
            ProspectsRootView(filter: .contacted)
                .tabItem {
                    Label("Contacted", systemImage: "checkmark.circle")
                }
            
            ProspectsRootView(filter: .uncontacted)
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
